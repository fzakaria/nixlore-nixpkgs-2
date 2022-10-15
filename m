From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaderc: fix glslc on aarch64-darwin
Date: Sat, 15 Oct 2022 14:06:23 +0000
Message-ID: <195466.rc996310975@nixpkgs.nixlore.dev>
In-Reply-To: <195466.patch.fe3b7c5e9dbb@nixpkgs.nixlore.dev>
References: <195466@nixpkgs.nixlore.dev> <195466.patch.fe3b7c5e9dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195466#discussion_r996310975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26375,7 +26375,9 @@ with pkgs;
>  
>    session-desktop = callPackage ../applications/networking/instant-messengers/session-desktop { };
>  
> -  shaderc = callPackage ../development/compilers/shaderc { };
> +  shaderc = callPackage ../development/compilers/shaderc {
> +    inherit (darwin) autoSignDarwinBinariesHook;

```suggestion
    inherit (darwin) autoSignDarwinBinariesHook cctools;
```
