From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pin Iosevka when building iosevka-comfy
Date: Tue, 21 Feb 2023 14:25:42 +0000
Message-ID: <217383.rc1113137846@nixpkgs.nixlore.dev>
In-Reply-To: <217383.rc1112721783@nixpkgs.nixlore.dev>
References: <217383@nixpkgs.nixlore.dev> <217383.rc1112721783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217383#discussion_r1113137846
X-GitHub-Login: lunik1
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

I am not sure how this would be done. We're not merging recursively, and even if we were `src` isn't a set so I don't think we could just specify `rev` and `hash` and pick up the rest from the base package. Did you have an idea on how to handle this?
