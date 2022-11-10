From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: make sparseCheckout a list of strings
Date: Thu, 10 Nov 2022 13:28:00 +0000
Message-ID: <200082.rc1019119155@nixpkgs.nixlore.dev>
In-Reply-To: <200082.rc1018179876@nixpkgs.nixlore.dev>
References: <200082@nixpkgs.nixlore.dev> <200082.rc1018179876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200082#discussion_r1019119155
X-GitHub-Login: subterfugue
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
> +  throw "Please provide files/patterns for sparseCheckout as a list of strings, passing a (multi-line) string in is not supported anymore"

I would say that I prefer this being an error more, but I'm the least experienced person here.
