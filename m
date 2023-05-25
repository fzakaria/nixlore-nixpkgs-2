From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros: init at 0.19.3
Date: Thu, 25 May 2023 17:19:56 +0000
Message-ID: <216044.rc1205814378@nixpkgs.nixlore.dev>
In-Reply-To: <216044.rc1104145168@nixpkgs.nixlore.dev>
References: <216044@nixpkgs.nixlore.dev> <216044.rc1104145168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216044#discussion_r1205814378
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

We certainly could make a NixOS module for Ouroboros, but it's not done in this PR.  If we did, I'd strongly suggest we should use the systemd unit produced by the existing Ouroboros build process (and placed in `${SYSTEMD_UNITDIR}`), rather than reverse-engineering it and duplicating the logic into the module.
