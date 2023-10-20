From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-lint-js: support cross compiling
Date: Fri, 20 Oct 2023 14:42:18 +0000
Message-ID: <224306.rc1367071799@nixpkgs.nixlore.dev>
In-Reply-To: <224306.rc1334928730@nixpkgs.nixlore.dev>
References: <224306@nixpkgs.nixlore.dev> <224306.rc1334928730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224306#discussion_r1367071799
X-GitHub-Login: ratsclub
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

@strager I think he meant something like [this](https://github.com/ratsclub/nixpkgs/blob/8d136b1d4ed0e5f7d661acd171695f9df030b3fd/pkgs/applications/misc/xmrig/default.nix#L54):

```suggestion
    installPhase = ''
      runHook preInstall
      cmake --install . --component build-tools
      runHook postInstall
    '';
```
