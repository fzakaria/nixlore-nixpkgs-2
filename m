From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix mips64 abi detection when not cross compiling
Date: Tue, 29 Mar 2022 21:47:45 +0000
Message-ID: <165746.rc837937927@nixpkgs.nixlore.dev>
In-Reply-To: <165746.rc837338640@nixpkgs.nixlore.dev>
References: <165746@nixpkgs.nixlore.dev> <165746.rc837338640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165746#discussion_r837937927
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -70,7 +70,11 @@ let
>          x86_64-solaris = "./Configure solaris64-x86_64-gcc";
>          riscv64-linux = "./Configure linux64-riscv64";

It isn't correct to assume that `system==mips64el && !isMips64n64` implies `isMips64n32`.  This is one of the reasons why `hostPlatform` is preferred over `builtins.system`.  If a switch-case dispatch style is needed it should dispatch on the gnu 5-tuple (which nixpkgs calls `config`) since that accounts for things like ABI and choice of libc.

I've integrated your recommendation but it needs a third else-branch, which I've added.
