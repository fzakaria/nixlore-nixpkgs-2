From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwl: 0.3.1 -> 0.4
Date: Wed, 25 Jan 2023 17:26:18 +0000
Message-ID: <212600.rc1086938396@nixpkgs.nixlore.dev>
In-Reply-To: <212600.patch.f4f7c7d6401f@nixpkgs.nixlore.dev>
References: <212600@nixpkgs.nixlore.dev> <212600.patch.f4f7c7d6401f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212600#discussion_r1086938396
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwl/default.nix b/pkgs/applications/window-managers/dwl/default.nix
> @@ -40,41 +48,43 @@ stdenv.mkDerivation rec {
> [...]
> -    install -d $out/bin
> -    install -m755 dwl $out/bin
> +
> +    install -Dm755 -t $out/bin/ dwl
> +    installManPage dwl.1
> +
>      runHook postInstall
>    '';

Upstream has a install target? https://github.com/djpohly/dwl/blob/8653b276927b6622d3c50f98d05380b27b9b007c/Makefile#L48-L54
