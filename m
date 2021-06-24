From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scli: pass python dependencies directly
Date: Thu, 24 Jun 2021 10:31:03 +0000
Message-ID: <128000.rc657827405@nixpkgs.nixlore.dev>
In-Reply-To: <128000.patch.10ced8afebd1@nixpkgs.nixlore.dev>
References: <128000@nixpkgs.nixlore.dev> <128000.patch.10ced8afebd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128000#discussion_r657827405
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26610,7 +26610,7 @@ in
>  
>    scite = callPackage ../applications/editors/scite { };
>  
> -  scli = callPackage ../applications/misc/scli { };
> +  scli = with python3Packages; callPackage ../applications/misc/scli { };

```suggestion
  scli = python3Packages.callPackage ../applications/misc/scli { };
```
