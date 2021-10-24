From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libb64: enable parallel builds
Date: Sun, 24 Oct 2021 18:54:13 +0000
Message-ID: <142770.rc735156831@nixpkgs.nixlore.dev>
In-Reply-To: <142770.patch.a478a757255e@nixpkgs.nixlore.dev>
References: <142770@nixpkgs.nixlore.dev> <142770.patch.a478a757255e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142770#discussion_r735156831
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libb64/default.nix b/pkgs/development/libraries/libb64/default.nix
> @@ -11,6 +11,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-9loDftr769qnIi00MueO86kjha2EiG9pnCLogp0Iq3c=";
>    };
>  
> +  patches = [
> +    # Fix parallel build failure: https://github.com/libb64/libb64/pull/9
> +    #  make[1]: *** No rule to make target 'libb64.a', needed by 'c-example1'.  Stop.
> +    ./parallel-make.patch

Let's fetch the patch from github instead of adding it to the nixpkgs tree

```suggestion
    (fetchpatch {
      src = "https://github.com/libb64/libb64/commit/4fe47c052e9123da8f751545deb48be08c3411f6.patch";
      sha256 = "00ic3lw72in0jg0b7w5633y8d994i3khpb49hxmd2y60l2h09mrm";
    })
```
