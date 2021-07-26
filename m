From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Mon, 26 Jul 2021 16:56:52 +0000
Message-ID: <130380.c886868145@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-886868145
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't see any logs related to locking, even with debugging enabled.

>To start with, is this a problem that already happens before the Pantheon 6 upgrade?

there was some issue with locking before, but not directly before the update https://github.com/NixOS/nixpkgs/issues/60496

>can you see messages like this when trying to suspend your system?

i see logs related to suspending, just nothing when clicking "lock"
```
Jul 26 17:51:36 gaming xsession[1794]: gnome-session-binary[1794]: DEBUG(+): GsmSystemd: received logind signal: PrepareForSleep
Jul 26 17:51:36 gaming xsession[1794]: gnome-session-binary[1794]: DEBUG(+): GsmSystemd: ignoring PrepareForSleep signal
Jul 26 17:51:36 gaming gnome-session-binary[1794]: DEBUG(+): GsmSystemd: received logind signal: PrepareForSleep
Jul 26 17:51:36 gaming gnome-session-binary[1794]: DEBUG(+): GsmSystemd: ignoring PrepareForSleep signal
Jul 26 17:51:36 gaming ModemManager[2352]: <info>  [sleep-monitor] system is about to suspend
Jul 26 17:51:36 gaming .io.elementary.[2049]: DisplayWidget.vala:152: Unknown network state, cannot show the good icon: NETWORK_STATE_FAILED
Jul 26 17:51:36 gaming dbus-daemon[984]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested by ':1.8' (uid=0 pid=985 comm="/nix/store/2pcpcqxn9kidwafdh1j9xnwfgi0b5ygg-networ" label="kernel")
Jul 26 17:51:36 gaming systemd[1]: Starting Network Manager Script Dispatcher Service...
Jul 26 17:51:36 gaming dbus-daemon[984]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
Jul 26 17:51:36 gaming systemd[1]: Started Network Manager Script Dispatcher Service.
Jul 26 17:51:36 gaming avahi-daemon[982]: Withdrawing address record for fe80::b73d:dce7:648e:9c84 on enp4s0.
Jul 26 17:51:36 gaming avahi-daemon[982]: Leaving mDNS multicast group on interface enp4s0.IPv6 with address fe80::b73d:dce7:648e:9c84.
Jul 26 17:51:36 gaming avahi-daemon[982]: Interface enp4s0.IPv6 no longer relevant for mDNS.
Jul 26 17:51:36 gaming avahi-daemon[982]: Withdrawing address record for 10.0.4.12 on enp4s0.
Jul 26 17:51:36 gaming avahi-daemon[982]: Leaving mDNS multicast group on interface enp4s0.IPv4 with address 10.0.4.12.
Jul 26 17:51:36 gaming avahi-daemon[982]: Interface enp4s0.IPv4 no longer relevant for mDNS.
Jul 26 17:51:36 gaming kernel: r8169 0000:04:00.0 enp4s0: Link is Down
Jul 26 17:51:36 gaming dnsmasq[1445]: reading /etc/resolv.conf
Jul 26 17:51:36 gaming dnsmasq[1445]: using nameserver 127.0.0.53#53
Jul 26 17:51:36 gaming dnsmasq[1445]: reading /etc/resolv.conf
Jul 26 17:51:36 gaming dnsmasq[1445]: using nameserver 127.0.0.53#53
Jul 26 17:51:36 gaming .io.elementary.[2049]: DisplayWidget.vala:152: Unknown network state, cannot show the good icon: NETWORK_STATE_FAILED
Jul 26 17:51:36 gaming dnsmasq[1445]: reading /etc/resolv.conf
Jul 26 17:51:36 gaming dnsmasq[1445]: using nameserver 127.0.0.53#53
Jul 26 17:51:36 gaming dnsmasq[1445]: reading /etc/resolv.conf
Jul 26 17:51:36 gaming dnsmasq[1445]: using nameserver 127.0.0.53#53
Jul 26 17:51:36 gaming systemd[1]: Starting Pre-Sleep Actions...
Jul 26 17:51:36 gaming systemd[1]: pre-sleep.service: Succeeded.
Jul 26 17:51:36 gaming systemd[1]: Finished Pre-Sleep Actions.
Jul 26 17:51:36 gaming systemd[1]: Reached target Sleep.
Jul 26 17:51:36 gaming systemd[1]: Starting Restart Syncthing after resume...
Jul 26 17:51:36 gaming systemd[1]: Starting Suspend...
Jul 26 17:51:36 gaming systemd-sleep[2494]: Suspending system...
Jul 26 17:51:36 gaming kernel: PM: suspend entry (deep)
...
```
>For locking, can the issue reproduce on a VM system?

no. locking does work in a fresh VM

resuming from suspend does not. it does not react. i guess that's due to the virtualization
