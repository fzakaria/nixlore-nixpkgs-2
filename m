From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiofile: fix static build
Date: Thu, 12 Nov 2020 01:52:39 +0000
Message-ID: <103270.rc521767488@nixpkgs.nixlore.dev>
In-Reply-To: <103270.patch.c3b1e7e7a907@nixpkgs.nixlore.dev>
References: <103270@nixpkgs.nixlore.dev> <103270.patch.c3b1e7e7a907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103270#discussion_r521767488
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audiofile/default.nix b/pkgs/development/libraries/audiofile/default.nix
> @@ -26,7 +27,25 @@ stdenv.mkDerivation rec {
>    };
>  
>    # fix build with gcc9
> -  NIX_CFLAGS_LINK = lib.optional (stdenv.system == "i686-linux") "-lgcc";
> +  NIX_CFLAGS_LINK =
> +    lib.optional (stdenv.system == "i686-linux") "-lgcc"
> +    ++ lib.optional static "-lstdc++";

```suggestion
    ++ lib.optional stdenv.targetPlatform.isStatic "-lstdc++";
```
