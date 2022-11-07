From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: make sparseCheckout a list of strings
Date: Mon, 07 Nov 2022 23:14:37 +0000
Message-ID: <200082.rc1015989472@nixpkgs.nixlore.dev>
In-Reply-To: <200082.patch.f6b07f0e2f58@nixpkgs.nixlore.dev>
References: <200082@nixpkgs.nixlore.dev> <200082.patch.f6b07f0e2f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200082#discussion_r1015989472
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -55,12 +55,14 @@ in
> [...]
> +assert nonConeMode -> (sparseCheckout != []);
>  
>  if md5 != "" then
>    throw "fetchgit does not support md5 anymore, please use sha256"
>  else if hash != "" && sha256 != "" then
>    throw "Only one of sha256 or hash can be set"
> +else if builtins.isString sparseCheckout then
> +  throw "Passing a (multi-line) string is not supported anymore, please provide files/patterns as a list of strings"

Might want to explicitly mention `sparseCheckout` in the error message, since this does not produce a trace by default.
