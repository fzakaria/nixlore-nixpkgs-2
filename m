From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 11 Feb 2021 17:22:05 +0000
Message-ID: <112477.rc574685002@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r574685002
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -56,11 +56,56 @@ Mix functions similarly to Rebar3, except we use `buildMix` instead of `buildReb
> [...]
> +  # to replace this with
> +  depsSha256 = "";
> +
> +  nodeDependencies =
> +    (pkgs.callPackage ./assets/default.nix { }).shell.nodeDependencies;
> +
> +in packages.buildMix {
> +  inherit name src version depsSha256;

Any particular reason to put these variables reasons in the `let` block, and inheriting them here, instead of defining them directly in the attribute set? This really is nitpicking, but I personally find it a bit confusing to read.
