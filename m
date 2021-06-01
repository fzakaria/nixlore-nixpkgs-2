From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix linking errors
Date: Tue, 01 Jun 2021 17:22:35 +0000
Message-ID: <124850.rc643335130@nixpkgs.nixlore.dev>
In-Reply-To: <124850.rc642907369@nixpkgs.nixlore.dev>
References: <124850@nixpkgs.nixlore.dev> <124850.rc642907369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124850#discussion_r643335130
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -14,7 +15,7 @@
>  
>  let
>    inherit (stdenv.hostPlatform) system;
> -  unwrapped = stdenv.mkDerivation {
> +  unwrapped = stdenv.mkDerivation rec {

`rec` when you don't need it is bad (or at least I warn for it nix-linter), but I don't think I've heard anyone say that `rec` in general is an antipattern.
