From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvg: unstable-2022-12-30 -> 2.1
Date: Tue, 19 Sep 2023 14:14:50 +0000
Message-ID: <256126.rc1330206064@nixpkgs.nixlore.dev>
In-Reply-To: <256126.patch.91414c639fe1@nixpkgs.nixlore.dev>
References: <256126@nixpkgs.nixlore.dev> <256126.patch.91414c639fe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256126#discussion_r1330206064
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -1,34 +1,60 @@
> [...]
>  
>    nativeBuildInputs = [ cmake pkg-config ];
>  
>    cmakeFlags = [
>      "-DOpenMVG_BUILD_EXAMPLES=${if enableExamples then "ON" else "OFF"}"
>      "-DOpenMVG_BUILD_DOC=${if enableDocs then "ON" else "OFF"}"
>      "-DTARGET_ARCHITECTURE=generic"
> +    "-DCLP_INCLUDE_DIR_HINTS=${clp}/include"

```suggestion
    "-DCLP_INCLUDE_DIR_HINTS=${lib.getDev clp}/include"
```
Same for other libraries below, in case they have multiple outputs.
