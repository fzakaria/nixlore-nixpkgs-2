From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] instaloader: init at 4.9.2
Date: Sat, 06 Aug 2022 15:08:03 +0000
Message-ID: <180851.rc939540378@nixpkgs.nixlore.dev>
In-Reply-To: <180851.rc939042183@nixpkgs.nixlore.dev>
References: <180851@nixpkgs.nixlore.dev> <180851.rc939042183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180851#discussion_r939540378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32273,6 +32273,8 @@ with pkgs;
>  
>    ideogram = callPackage ../applications/graphics/ideogram { };
>  
> +  instaloader = with python3Packages; toPythonApplication instaloader;

I didn't test before if that works but the following should:

```suggestion
  instaloader = python3Packages.callPackage ../tools/misc/instaloader { };
```
