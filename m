From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Sat, 02 Apr 2022 07:35:15 +0000
Message-ID: <166537.rc841033708@nixpkgs.nixlore.dev>
In-Reply-To: <166537.rc840724192@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.rc840724192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r841033708
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
> @@ -1,17 +1,62 @@
> [...]
>  
>    graalvm11-ce = mkGraal rec {
> -    version = "22.0.0.2";
> +    config = {
> +      x86_64-darwin = {
> +        arch = "darwin-amd64";
> +        products = commonProducts ++ [ "python-installable-svm" ];
> +        version = graalvm11-ce-release-version;

That is what we had before and I tried that but this leads to a problem in the update script when creating the
`product|javaVersion|graalVersion` for each platform.

Since we have now two possible versions, dev and release depending on the platform, I need to specify them per platform. Otherwise the defaultVersion overwrites the dev version in the `graalvmXX-ce-sources.json` file or vice versa.

That was one of the reasons why I first added a new `graalvmXX-ce-dev` name because then I had only one version per derivation, eg. dev for `graalvmXX-ce-dev` and release for `graalvmXX-ce` so I didn't have to distinguish.

I don't like the current repetition either but we need it temporarily. Since we are planning to remove the dev versions when `aarch64-darwin` makes it into the release, we can then remove this repetition too.
