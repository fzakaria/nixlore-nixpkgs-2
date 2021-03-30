From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Tue, 30 Mar 2021 15:38:13 +0000
Message-ID: <117591.rc604212560@nixpkgs.nixlore.dev>
In-Reply-To: <117591@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r604212560
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
> @@ -1,15 +1,17 @@
> [...]
> +, needBareMetal ? true
> +}:
>  
>  let
>  
>    useLLVM = stdenv.hostPlatform.useLLVM or false;
> -  bareMetal = stdenv.hostPlatform.parsed.kernel.name == "none";
> +  bareMetal = needBareMetal || (stdenv.hostPlatform.parsed.kernel.name == "none");

```suggestion
  bareMetal = stdenv.hostPlatform.parsed.kernel.name == "none";
  haveLibc = stdenv.cc.libc != null;
```
