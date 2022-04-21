From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Thu, 21 Apr 2022 23:20:35 +0000
Message-ID: <109094.rc855659080@nixpkgs.nixlore.dev>
In-Reply-To: <109094.patch.d7f2fb4cff01@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev> <109094.patch.d7f2fb4cff01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#discussion_r855659080
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/modules-closure.nix b/pkgs/build-support/kernel/modules-closure.nix
> @@ -3,13 +3,14 @@
>  # the modules identified by `rootModules', plus their dependencies.
>  # Also generate an appropriate modules.dep.
>  
> -{ stdenvNoCC, kernel, firmware, nukeReferences, rootModules
> -, kmod, allowMissing ? false }:
> +{ writers, stdenvNoCC, kernel, firmware, rootModules

This is not using `writers.writeRust` anymore?
