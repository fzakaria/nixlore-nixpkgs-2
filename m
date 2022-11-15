From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: make sparseCheckout a list of strings
Date: Tue, 15 Nov 2022 18:39:27 +0000
Message-ID: <200082.rc1023141324@nixpkgs.nixlore.dev>
In-Reply-To: <200082.rc1023129757@nixpkgs.nixlore.dev>
References: <200082@nixpkgs.nixlore.dev> <200082.rc1023129757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200082#discussion_r1023141324
X-GitHub-Login: winterqt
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

> It seems to depend on cone/non-cone mode. The latter only accepts directories.

Correct, but I think we can use directories here, since non-cone mode is deprecated, and can be removed from Git at any time. Thoughts?
