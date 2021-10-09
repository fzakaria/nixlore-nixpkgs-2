From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: 0.pre+unstable=2021-10-05 -> 0.pre+unstable=2021-10-09
Date: Sat, 09 Oct 2021 18:13:10 +0000
Message-ID: <141120.rc725519124@nixpkgs.nixlore.dev>
In-Reply-To: <141120.patch.882ed22e5cfc@nixpkgs.nixlore.dev>
References: <141120@nixpkgs.nixlore.dev> <141120.patch.882ed22e5cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141120#discussion_r725519124
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -34,11 +34,12 @@ stdenv.mkDerivation rec {
>      sed -i '/SHELL =.*/ d' makefile
>    '';
>  
> -  preBuild = ''
> -    # otherwise cbqn defaults to clang
> -    makeFlagsArray+=("CC=$CC")
> +  makeFlags = [
> +    "CC=cc"

```suggestion
    "CC=${stdenv.cc.targetPrefix}cc"
```
