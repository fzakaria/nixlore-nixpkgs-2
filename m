From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: init at 13_beta
Date: Mon, 03 May 2021 02:58:03 +0000
Message-ID: <120352.c830995961@nixpkgs.nixlore.dev>
In-Reply-To: <120352@nixpkgs.nixlore.dev>
References: <120352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120352#issuecomment-830995961
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> @peterhoeg do you know what else needs to be done for dbus services ?

Add it to `services.dbus.packages`.

Couple of other things:

1. those dbus .service files expect dbus to spawn the various executables directly (they contain Exec). I'm not sure if
   this is due to upstream just not doing it properly or if it has something to do with how you're building it but it
   should instead use systemd to activate a service:

Example:

```conf
[D-BUS Service]
Name=net.openvpn.v3.configuration
Exec=/run/current-system/sw/bin/false
SystemdService=net.openvpn.v3.sessions.service
```

This of course requires systemd unit definitions as well.

2. there is also an empty directory structure in $out/var/lib/openvpn3/configs. I don't know if you need openvpn3 to
   look in /var/lib/openvpn3/configs for anything, but if you do, that will not work.
