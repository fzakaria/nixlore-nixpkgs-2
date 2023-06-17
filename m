From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Separate cache and unwrapped derivations
Date: Sat, 17 Jun 2023 08:17:54 +0000
Message-ID: <238177.rc1232991181@nixpkgs.nixlore.dev>
In-Reply-To: <238177.r1484717513@nixpkgs.nixlore.dev>
References: <238177@nixpkgs.nixlore.dev> <238177.r1484717513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238177#discussion_r1232991181
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
> @@ -32,30 +44,75 @@
> [...]
> +                    includedEngineArtifacts.platform.${os}.${architecture}))
> +                [ ]
> +                (builtins.attrNames includedEngineArtifacts.platform.${os})))
> +            [ ]
> +            (builtins.attrNames (includedEngineArtifacts.platform or { }))))
> +      );
> +
> +  cacheDir = symlinkJoin {

We know that engine artifacts cannot be symlinked. Are we sure that other files in `bin/cache` can?
