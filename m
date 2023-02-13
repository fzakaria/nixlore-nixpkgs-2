From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros: init at 0.19.3
Date: Mon, 13 Feb 2023 11:07:59 +0000
Message-ID: <216044.rc1104318145@nixpkgs.nixlore.dev>
In-Reply-To: <216044.rc1104145168@nixpkgs.nixlore.dev>
References: <216044@nixpkgs.nixlore.dev> <216044.rc1104145168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216044#discussion_r1104318145
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ouroboros/default.nix b/pkgs/applications/networking/ouroboros/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    fuse
> +    libgcrypt
> +    pkgconfig
> +    protobuf
> +    protobufc
> +    systemd
> +  ];
> +  cmakeFlags = [ "-DSYSTEMD_UNITDIR=${placeholder "out"}/etc/systemd/system" ];

Looking at my system, other packages seem to be divided on the matter:
- some install to `lib/systemd/system`
  - mdmonitor, mdadm
  - nix-daemon
- some install to `etc/systemd/system`
  - dbus
  - polkit
  - rtkit
  - accounts-daemon
- systemd itself has a bunch of services in `example/systemd/system`
  - I assume this is a special case, probably not the one to go for
- others have a dedicated output that is a directory containing just the unit
  - I don't really understand why, vs having the output be the unit directly — maybe to avoid future breakage of dependents if they need to add more files (`nix-support` et cetera?)
