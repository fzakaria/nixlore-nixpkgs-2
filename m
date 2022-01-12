From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Wed, 12 Jan 2022 12:25:56 +0000
Message-ID: <133431.rc783027402@nixpkgs.nixlore.dev>
In-Reply-To: <133431.patch.69af73d4b05f@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev> <133431.patch.69af73d4b05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#discussion_r783027402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation {
>      inherit sha256;
>    };
>  
> -  patches = optional crossBuildTools ./cross-tools-flags.patch;
> +  patches = patches ++ (optional crossBuildTools ./cross-tools-flags.patch);

```suggestion
  patches = patches ++ optional crossBuildTools ./cross-tools-flags.patch;
```
