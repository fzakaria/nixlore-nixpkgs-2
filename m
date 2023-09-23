From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-lint-js: support cross compiling
Date: Sat, 23 Sep 2023 06:03:58 +0000
Message-ID: <224306.rc1334928730@nixpkgs.nixlore.dev>
In-Reply-To: <224306.patch.6daf525c9d39@nixpkgs.nixlore.dev>
References: <224306@nixpkgs.nixlore.dev> <224306.patch.6daf525c9d39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224306#discussion_r1334928730
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/quick-lint-js/default.nix b/pkgs/development/tools/quick-lint-js/default.nix
> @@ -12,11 +10,40 @@ stdenv.mkDerivation rec {
> [...]
> +    cmakeFlags = [
> +      "-DQUICK_LINT_JS_ENABLE_BUILD_TOOLS=ON"
> +      # Temporary workaround for https://github.com/NixOS/nixpkgs/pull/108496#issuecomment-1192083379
> +      "-DCMAKE_SKIP_BUILD_RPATH=ON"
> +    ];
> +    ninjaFlags = "quick-lint-js-build-tools";
> +
> +    installPhase = ''

missing pre and post runHook's
