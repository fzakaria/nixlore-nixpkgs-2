From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: make sparseCheckout a list of strings
Date: Tue, 15 Nov 2022 18:36:22 +0000
Message-ID: <200082.rc1023138751@nixpkgs.nixlore.dev>
In-Reply-To: <200082.rc1023129757@nixpkgs.nixlore.dev>
References: <200082@nixpkgs.nixlore.dev> <200082.rc1023129757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200082#discussion_r1023138751
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -55,13 +55,16 @@ in
> [...]
>  if md5 != "" then
>    throw "fetchgit does not support md5 anymore, please use sha256"
>  else if hash != "" && sha256 != "" then
>    throw "Only one of sha256 or hash can be set"
>  else
> +# Added 2022-11-12
> +lib.warnIf (builtins.isString sparseCheckout)
> +  "Please provide files/patterns for sparseCheckout as a list of strings, passing a (multi-line) string is deprecated"

It seems to depend on cone/non-cone mode. The latter only accepts directories.

> The subset of files is chosen by providing a list of directories in cone mode (which is recommended), or by providing a list of patterns in non-cone mode.

(git-sparse-checkout(1))

But if you think it is the more common case (it probably is since it is recommended), then I can change it.
