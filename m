From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: use lib.meta.availableOn instead of meta.available
Date: Sun, 06 Aug 2023 02:34:27 +0000
Message-ID: <247415.rc1285144310@nixpkgs.nixlore.dev>
In-Reply-To: <247415.patch.d0f6f301ebbb@nixpkgs.nixlore.dev>
References: <247415@nixpkgs.nixlore.dev> <247415.patch.d0f6f301ebbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247415#discussion_r1285144310
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/atuin/default.nix b/pkgs/tools/misc/atuin/default.nix
> @@ -37,6 +37,16 @@ rustPlatform.buildRustPackage rec {
>        --zsh <($out/bin/atuin gen-completions -s zsh)
>    '';
> 
> +  nativeCheckInputs = lib.optionals (lib.meta.availableOn stdenv.buildPlatform xvfb-run) [
> +    xvfb-run

Undeclared.
