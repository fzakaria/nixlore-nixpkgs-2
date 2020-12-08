From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Tue, 08 Dec 2020 04:10:15 +0000
Message-ID: <105026.rc538019827@nixpkgs.nixlore.dev>
In-Reply-To: <105026.rc530986656@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.rc530986656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r538019827
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/default.nix b/pkgs/development/compilers/llvm/10/default.nix
> @@ -114,6 +114,22 @@ let
>        '' + mkExtraBuildCommands cc;
>      };
>  
> +    cctoolsClangNoLibcxx = wrapCCWith rec {

Unfortunately, it's not easy to get around. We could add some helper function since lld, cctools, and binutils will all need the same 3 stage process I think (if binutils works at all).
