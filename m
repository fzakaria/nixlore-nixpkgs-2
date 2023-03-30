From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't set NIX_LIB*_IN_SELF_RPATH by default
Date: Thu, 30 Mar 2023 17:39:48 +0000
Message-ID: <223861.rc1153585393@nixpkgs.nixlore.dev>
In-Reply-To: <223861.rc1153153435@nixpkgs.nixlore.dev>
References: <223861@nixpkgs.nixlore.dev> <223861.rc1153153435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223861#discussion_r1153585393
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

Cross-compilation case is a great point! I'll spend some time today to understand how `nixpkgs` plumbs `rpath` details there and get back.
