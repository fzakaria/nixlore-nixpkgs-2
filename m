From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Thu, 13 Jan 2022 12:59:41 +0000
Message-ID: <154764.rc783934410@nixpkgs.nixlore.dev>
In-Reply-To: <154764.patch.69ec03d112f9@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.patch.69ec03d112f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r783934410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33277,7 +33277,9 @@ with pkgs;
>  
>    pgmanage = callPackage ../applications/misc/pgmanage { };
>  
> -  pgadmin = callPackage ../applications/misc/pgadmin {
> +  pgadmin4 = callPackage ../tools/admin/pgadmin { };
> +
> +  pgadmin3 = callPackage ../applications/misc/pgadmin {

Both packages should be in the same directory and only differ in the name of the nix file. I suggest we keep 4 as default.nix and name 3 as 3.nix.

```suggestion
  pgadmin_4 = callPackage ../tools/admin/pgadmin { };

  pgadmin_3 = callPackage ../applications/misc/pgadmin {
```
