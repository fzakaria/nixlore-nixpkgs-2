From: "dsommers" <dsommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: init at 13_beta
Date: Fri, 28 May 2021 21:31:01 +0000
Message-ID: <120352.c850686735@nixpkgs.nixlore.dev>
In-Reply-To: <120352@nixpkgs.nixlore.dev>
References: <120352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120352#issuecomment-850686735
X-GitHub-Login: dsommers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, upstream OpenVPN 3 Linux developer here :)

First, in regards to the D-Bus .service files, I was not aware that `SystemdService=` was required. I thought that was only needed if the service was to be managed by systemd itself, as I would like to keep the ties to systemd to a bare minimum as possible. IIRC, I followed this [guide](http://raphael.slinckx.net/blog/documents/dbus-tutorial) in the early implementation, which is referenced by the [official D-Bus documentaion](https://www.freedesktop.org/wiki/IntroductionToDBus/#activation).  This was written ages before systemd was even invented, so it might be outdated, but it's the only documentation I could find back then.  

That said, I'm open to fix things so that it is correct.

In regards to 2), yes that directory is used.  It is used by `openvpn3-service-configmgr`.  In OpenVPN 3 Linux, we're trying really hard to do privilege separation well.  But that means that there are information the user on the system possess, which is unavailable to the VPN client process (`openvpn3-service-client`).  This has been an issue with OpenVPN 2.x as well on systems with SELinux enabled, hence there is a `$HOME/.cert` folder with a security context label the `openvpn` process can reach.

This is solved that the OpenVPN 3 front-end (`openvpn3`, `openvpn2`, `openvpn3-autoload` and, in this context, `openvpn3-as`) does an initial parsing of the configuration profile, embeds all needed file artifacts (key files, certs, etc) as [inlined options](https://github.com/OpenVPN/openvpn/blob/master/doc/man-sections/inline-files.rst) and sends it to the `net.openvpn.v3.configuration` service (`openvpn3-service-configmgr`).  With this import, a [`persistent` flag](https://github.com/OpenVPN/openvpn3-linux/blob/master/docs/dbus/dbus-service-net.openvpn.v3.configuration.md#method-netopenvpnv3configurationimport) is indicated.  If that is `true`, the configuration file will be saved to disk in `/var/lib/openvpn3/configs` together with some more meta-configuration data.  This directory and these files should only be available to the `openvpn` user/group and should be as locked down to `openvpn3-service-configmgr` as possible.

Some more details here:
* https://github.com/OpenVPN/openvpn3-linux/blob/master/docs/man/openvpn3-config-import.1.rst#options
* https://github.com/OpenVPN/openvpn3-linux/blob/master/docs/man/openvpn3-config-manage.1.rst

I hope this helped clarifying a few more details.  Feel free to reach out anytime you have questions!
