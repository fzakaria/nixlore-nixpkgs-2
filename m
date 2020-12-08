From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vncdo: 0.11.2 -> 0.12.0
Date: Tue, 08 Dec 2020 21:53:24 +0000
Message-ID: <106380.rc538835216@nixpkgs.nixlore.dev>
In-Reply-To: <106380.patch.2d086a1002fe@nixpkgs.nixlore.dev>
References: <106380@nixpkgs.nixlore.dev> <106380.patch.2d086a1002fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106380#discussion_r538835216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8340,7 +8340,7 @@ in
>  
>    vmtouch = callPackage ../tools/misc/vmtouch { };
>  
> -  vncdo = callPackage ../tools/admin/vncdo { };
> +  vncdo = with python3Packages; toPythonApplication vncdo;

```suggestion
  vncdo = python3Packages.toPythonApplication vncdo;
```
