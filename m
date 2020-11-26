From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 26 Nov 2020 12:11:22 +0000
Message-ID: <105026.rc530986656@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r530986656
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/default.nix b/pkgs/development/compilers/llvm/10/default.nix
> @@ -114,6 +114,22 @@ let
>        '' + mkExtraBuildCommands cc;
>      };
>  
> +    cctoolsClangNoLibcxx = wrapCCWith rec {

There's a lot of duplication here with the `lldClang*` versions. This is complicated enough without having to maintain it over ~5 different clang versions. Is there a better way?
