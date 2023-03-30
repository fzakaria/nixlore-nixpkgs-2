From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't set NIX_LIB*_IN_SELF_RPATH by default
Date: Thu, 30 Mar 2023 21:58:06 +0000
Message-ID: <223861.rc1153827685@nixpkgs.nixlore.dev>
In-Reply-To: <223861.rc1153153435@nixpkgs.nixlore.dev>
References: <223861@nixpkgs.nixlore.dev> <223861.rc1153153435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223861#discussion_r1153827685
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -115,8 +115,6 @@ let
>      ''
>        export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
>        export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
> -      ${lib.optionalString (system == "x86_64-linux") "NIX_LIB64_IN_SELF_RPATH=1"}
> -      ${lib.optionalString (system == "mipsel-linux") "NIX_LIB32_IN_SELF_RPATH=1"}

> Is it fair to say NIX_LIB*_IN_SELF_RPATH should only be set for multiStdenv? If so, the variables could be set conditionally there.

Ideally (if non-multilib environment used `lib` everywhere consistently) - yes. In practice I don't think we are there yet. We probably want both `lib` and `lib64` to still be pulled in. Normally I would expect `NIX_LDFLAGS` to apply to host toolchains (and `NIX_LDFLAGS_FOR_BUILD` / `NIX_LDFLAGS_FOR_TARGET` be disambiguating variables).

On the other hand looking at the history far back it was added before cross-compilation was a well-supported target: https://github.com/NixOS/nixpkgs/commit/d9213df2c107753963f99e34a100c8e16ed76d06 . It probably outlived it's purpose and we have many other ways to influence the driver.

Let's try your change as is and see if it works on multilib.
