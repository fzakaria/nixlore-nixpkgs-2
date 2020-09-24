From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Thu, 24 Sep 2020 09:13:28 +0000
Message-ID: <98541.rc494161800@nixpkgs.nixlore.dev>
In-Reply-To: <98541.rc493491582@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev> <98541.rc493491582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#discussion_r494161800
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -157,9 +180,26 @@ in rec {
> [...]
> +        };
>        };
>  
>        llvmPackages_7 = {
> +        clang-unwrapped = {
> +          name = "bootstrap-stage0-clang";
> +          outPath = bootstrapTools;
> +          version = bootstrapClangVersion;

`mkExtraBuildCommands` uses this to get the correct path to clang headers. The stdenv is a little odd currently in that `llvmPackages_7` is actually llvm and friends version 4.0.1 from bootstrap tools, but I'm not addressing that here.

(This is really part of #94427)
