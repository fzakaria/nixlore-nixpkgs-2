From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build from source
Date: Wed, 02 Dec 2020 02:34:07 +0000
Message-ID: <105636.rc533855735@nixpkgs.nixlore.dev>
In-Reply-To: <105636.patch.03e502e6de6b@nixpkgs.nixlore.dev>
References: <105636@nixpkgs.nixlore.dev> <105636.patch.03e502e6de6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105636#discussion_r533855735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
> @@ -13,58 +21,91 @@
> [...]
> -  nativeBuildInputs = [
> -    makeWrapper
> -    autoPatchelfHook
> -    icoutils
> -  ];
> +  envSpec = ./gradle-env.json;
> +  nativeBuildInputs = [ bison flex icoutils libarchive makeWrapper ];
> +  buildJdk = jdk;

This variable is not used anywhere and has no special meaning in buildGradle. Please define it in the other derviation as an default input instead of here.
