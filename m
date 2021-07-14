From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdiff-backup: 1.3.3 -> 2.0.5
Date: Wed, 14 Jul 2021 01:09:43 +0000
Message-ID: <129992.rc669208979@nixpkgs.nixlore.dev>
In-Reply-To: <129992.patch.aab4b6b4933d@nixpkgs.nixlore.dev>
References: <129992@nixpkgs.nixlore.dev> <129992.patch.aab4b6b4933d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129992#discussion_r669208979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/rdiff-backup/default.nix b/pkgs/tools/backup/rdiff-backup/default.nix
> @@ -1,23 +1,36 @@
> [...]
> +    substituteInPlace src/rdiff_backup/Globals.py \
> +      --replace 'version = "DEV"' 'version = "${version}"'
> +  '';
> +
> +  buildInputs = [ librsync ];
>  
> -  buildInputs = [ librsync gnused ];
> +  nativeBuildInputs = with pypkgs; [ setuptools_scm ];

```suggestion
  nativeBuildInputs = with pypkgs; [ setuptools-scm ];
```
deprecated alias
