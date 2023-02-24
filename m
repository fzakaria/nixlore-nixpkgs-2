From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pin Iosevka when building iosevka-comfy
Date: Fri, 24 Feb 2023 06:36:20 +0000
Message-ID: <217383.rc1116556510@nixpkgs.nixlore.dev>
In-Reply-To: <217383.rc1112721783@nixpkgs.nixlore.dev>
References: <217383@nixpkgs.nixlore.dev> <217383.rc1112721783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217383#discussion_r1116556510
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/comfy.nix b/pkgs/data/fonts/iosevka/comfy.nix
> @@ -23,25 +23,40 @@ let
> [...]
> +    (iosevka.override rec {
> +      inherit set privateBuildPlan;
> +      buildNpmPackage = args: superBuildNpmPackage
> +        (args // {
> +          inherit version;
> +
> +          src = fetchFromGitHub {
> +            owner = "be5invis";

Absolutely not. I just thought you might :-). Let's keep it like this then.
