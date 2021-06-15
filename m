From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:21:58 +0000
Message-ID: <126894.rc651379696@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651379696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
> @@ -1,14 +1,15 @@
> [...]
>  
>    unpackPhase = ''
>      cp ${./libredirect.c} libredirect.c
>      cp ${./test.c} test.c
>    '';
>  
> -  libName = "libredirect" + stdenv.targetPlatform.extensions.sharedLibrary;
> +  libName = "${pname}" + stdenv.targetPlatform.extensions.sharedLibrary;

```suggestion
  libName = "${pname}${stdenv.targetPlatform.extensions.sharedLibrary}";
```
