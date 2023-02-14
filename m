From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.optionalAttrs
Date: Tue, 14 Feb 2023 20:01:58 +0000
Message-ID: <216365.rc1106312780@nixpkgs.nixlore.dev>
In-Reply-To: <216365@nixpkgs.nixlore.dev>
References: <216365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216365#discussion_r1106312780
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
> @@ -282,10 +282,10 @@ stdenv.mkDerivation rec {
> [...]
>        };
>  
> -    in (if !stdenv.hostPlatform.isDarwin then {
> +    in (lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
>        # `extracted` doesn’t work on darwin
>        shebang = callPackage ../shebang-test.nix { inherit runLocal extracted bazelTest distDir; bazel = bazel_self;};
> -    } else {}) // {
> +    }) // {

Parens like these will no longer be needed with this change.
