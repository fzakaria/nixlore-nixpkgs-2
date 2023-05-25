From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros: init at 0.19.3
Date: Thu, 25 May 2023 17:15:51 +0000
Message-ID: <216044.rc1205810761@nixpkgs.nixlore.dev>
In-Reply-To: <216044.rc1104145168@nixpkgs.nixlore.dev>
References: <216044@nixpkgs.nixlore.dev> <216044.rc1104145168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216044#discussion_r1205810761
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

Sorry, I think I misapprehended your question.  This line does not write to `/etc` (the global path), which would not work of course :slightly_smiling_face:, but `${placeholder "out"}/etc`, a local path under the `out` output for this derivation, i.e. the global path `/nix/store/…-ouroboros-0.19.3/etc/systemd/system`.  In doing so it follows a pattern adhered to by several — but not all — other packages in `nixpkgs`.  There are some alternative conventions I've found in `nixpkgs` that I have listed above; I don't have a particular preference, so if you prefer one or the other I have no real qualms about changing this package to adhere to a different one.

But either way I don't think anybody is suggesting this package should install to the global `/etc` :slightly_smiling_face:
