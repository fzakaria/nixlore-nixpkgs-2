From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Sat, 11 Feb 2023 19:05:16 +0000
Message-ID: <202347.rc1103681476@nixpkgs.nixlore.dev>
In-Reply-To: <202347.rc1099303525@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.rc1099303525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1103681476
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -204,98 +205,40 @@ in rec {
> [...]
> 
> -    realBuilder = "${unpack}/bin/bash";
> +    realBuilder = "${bootstrapTools}/bin/bash";
> 
> +    tools = bootstrapTools;
>      buildCommand = ''
> -      export PATH=${unpack}/bin
> +      export PATH=$tools/bin

We could, but I believe the intention here was to eliminate the rest of stdenv from PATH and create a pure environment. I'll add a comment for it.
