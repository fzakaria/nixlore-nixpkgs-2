From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cleanup
Date: Thu, 17 Nov 2022 13:39:21 +0000
Message-ID: <201611.rc1025201426@nixpkgs.nixlore.dev>
In-Reply-To: <201611.rc1025024959@nixpkgs.nixlore.dev>
References: <201611@nixpkgs.nixlore.dev> <201611.rc1025024959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201611#discussion_r1025201426
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xxh/default.nix b/pkgs/tools/networking/xxh/default.nix
> @@ -1,19 +1,16 @@
> [...]
> +, python3
>  , openssh
>  , nixosTests
> -, pythonOlder
>  }:
>  
> -buildPythonApplication rec{
> +python3.pkgs.buildPythonApplication rec{

I've looked it up in the manual again and apparently this is indeed the intended way for packages that are pure applications (provide no python library).

Only for apps that also provide a library should you make them part of the `pythonPackages` set using `buildPythonPackage` and then `toPythonApplication` them in all-packages.
