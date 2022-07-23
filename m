From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] create_ap: fix path
Date: Sat, 23 Jul 2022 08:46:43 +0000
Message-ID: <181257.c1193089064@nixpkgs.nixlore.dev>
In-Reply-To: <181257@nixpkgs.nixlore.dev>
References: <181257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181257#issuecomment-1193089064
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @SCOTT-HAMILTON thanks for working on this module and package :)

If the script `create_ap` is missing some dependencies we should definitely add them. Because `create_ap` could also be run from the command line outside of the module, I added the dependencies to the `wrapProgram` path here `pkgs/os-specific/linux/linux-wifi-hotspot/default.nix`:
```
  postInstall = ''
    wrapProgram $out/bin/create_ap \
      --prefix PATH : ${lib.makeBinPath [
          hostapd getopt iw which dnsmasq iproute2 flock iptables gawk
        ]}
```

Maybe we should the missing dependencies here instead?
