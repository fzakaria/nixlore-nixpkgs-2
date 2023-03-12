From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Mar 2023 23:38:25 +0000
Message-ID: <209870.rc1133343175@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1133343175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
> @@ -273,4 +273,45 @@ in
> [...]
> +        touch $out
> +        runHook postInstall
> +      '';
> +      checkPhase = ''
> +        runHook preCheck
> +        diff -sr ${pkgs.gcc-unwrapped.checksum}/checksums ${gcc-stageCompare.checksum}/checksums
> +        runHook postCheck
> +      '';

I think we want to use runCommand instead
