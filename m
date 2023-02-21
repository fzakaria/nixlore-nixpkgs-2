From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pin Iosevka when building iosevka-comfy
Date: Tue, 21 Feb 2023 08:31:59 +0000
Message-ID: <217383.rc1112720282@nixpkgs.nixlore.dev>
In-Reply-To: <217383.patch.b68a2fc6d4b2@nixpkgs.nixlore.dev>
References: <217383@nixpkgs.nixlore.dev> <217383.patch.b68a2fc6d4b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217383#discussion_r1112720282
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/comfy.nix b/pkgs/data/fonts/iosevka/comfy.nix
> @@ -23,25 +23,40 @@ let
> [...]
> +      buildNpmPackage = args: superBuildNpmPackage
> +        (args // {
> +          inherit version;
> +
> +          src = fetchFromGitHub {
> +            owner = "be5invis";
> +            repo = "iosevka";
> +            rev = "ad1e247a3fb8d2e2561122e8e57dcdc86a23df77";

why this revision and not a tag?
