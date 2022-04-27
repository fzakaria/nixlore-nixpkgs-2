From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Pgadmin update 6.8, fix build breakage on master
Date: Wed, 27 Apr 2022 15:07:51 +0000
Message-ID: <169370.rc859918684@nixpkgs.nixlore.dev>
In-Reply-To: <169370.patch.0c8e4f4f1909@nixpkgs.nixlore.dev>
References: <169370@nixpkgs.nixlore.dev> <169370.patch.0c8e4f4f1909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169370#discussion_r859918684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -1,21 +1,23 @@
> [...]
>  
>  let
>  
>    pname = "pgadmin";
> -  version = "6.7";
> +  majorVersion = "6";
> +  minorVersion = "8";
> +  version = "${majorVersion}.${minorVersion}";

Please revert that. We have ``lib.versions.majorMinor``, ``lib.versions.major`` and ``lib.versions.minor``.
