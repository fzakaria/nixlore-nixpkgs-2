From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] LuaJIT: 2.0.5-2022-09-13, 2.1.0-2022-10-04 -> 2.0.1693340858, 2.1.1693350652
Date: Mon, 04 Sep 2023 06:21:49 +0000
Message-ID: <252900.rc1314481949@nixpkgs.nixlore.dev>
In-Reply-To: <252900.rc1314165876@nixpkgs.nixlore.dev>
References: <252900@nixpkgs.nixlore.dev> <252900.rc1314165876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252900#discussion_r1314481949
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/2.0.nix b/pkgs/development/interpreters/luajit/2.0.nix
> @@ -1,13 +1,13 @@
>  { self, callPackage, fetchFromGitHub, lib, passthruFun }:
>  
> -callPackage ./default.nix {
> -  version = "2.0.5-2022-09-13";
> +callPackage ./default.nix rec {
> +  version = "2.0.${lib.fileContents ${src}/.relver}";

Sorry about that, looks like I haven't pushed all the changes.

Ok, I don't have better any idea than hard-coding git commit timestamp.
