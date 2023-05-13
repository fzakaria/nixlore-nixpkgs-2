From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros: init at 0.19.3
Date: Sat, 13 May 2023 10:53:52 +0000
Message-ID: <216044.rc1192964453@nixpkgs.nixlore.dev>
In-Reply-To: <216044.rc1104145168@nixpkgs.nixlore.dev>
References: <216044@nixpkgs.nixlore.dev> <216044.rc1104145168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216044#discussion_r1192964453
X-GitHub-Login: JulienMalka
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

Hey @Twey, the way to setup systemd units on nixos is to create a nixos module ! You can't write to `/etc` from inside a nix build because they are performed in a sandbox.
