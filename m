From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: (cross) take python3 from buildPackages
Date: Mon, 01 May 2023 12:54:38 +0000
Message-ID: <227707.rc1181555076@nixpkgs.nixlore.dev>
In-Reply-To: <227707.patch.1de8d2f180af@nixpkgs.nixlore.dev>
References: <227707@nixpkgs.nixlore.dev> <227707.patch.1de8d2f180af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227707#discussion_r1181555076
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -55,7 +56,7 @@
>  buildFun:
>  
>  let
> -  python3WithPackages = python3.withPackages(ps: with ps; [
> +  python3WithPackages = buildPackages.python3.withPackages(ps: with ps; [

```suggestion
  python3WithPackages = python3.pythonForBuild.withPackages(ps: with ps; [
```
