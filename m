From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: wrap with ld-wrapper
Date: Wed, 14 Sep 2022 20:13:43 +0000
Message-ID: <172452.rc971253418@nixpkgs.nixlore.dev>
In-Reply-To: <172452.rc946160312@nixpkgs.nixlore.dev>
References: <172452@nixpkgs.nixlore.dev> <172452.rc946160312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172452#discussion_r971253418
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -30,6 +31,35 @@ stdenv.mkDerivation rec {
> [...]
> +    targetPrefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform)
> +                                          (stdenv.targetPlatform.config + "-");
> +  in ''
> +    mkdir -p $out/nix-support
> +
> +    mv $out/bin/mold $out/bin/.mold
> +
> +    export prog=$out/bin/.mold

I don't think this would help here.
