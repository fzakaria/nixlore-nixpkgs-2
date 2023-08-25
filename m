From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdiff-backup: 2.0.5 -> 2.2.5
Date: Fri, 25 Aug 2023 16:13:29 +0000
Message-ID: <250370.rc1305871654@nixpkgs.nixlore.dev>
In-Reply-To: <250370.patch.200009610a4a@nixpkgs.nixlore.dev>
References: <250370@nixpkgs.nixlore.dev> <250370.patch.200009610a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250370#discussion_r1305871654
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/rdiff-backup/default.nix b/pkgs/tools/backup/rdiff-backup/default.nix
> @@ -1,36 +1,34 @@
> [...]
> -  postPatch = ''
> -    substituteInPlace src/rdiff_backup/Globals.py \
> -      --replace 'version = "DEV"' 'version = "${version}"'
> -  '';
> +    buildInputs = [librsync];
>  
> -  buildInputs = [ librsync ];
> +    nativeBuildInputs = with pypkgs; [setuptools-scm pyyaml];

`pyyaml` is only needed in `propagatedBuildInputs`.
```suggestion
    nativeBuildInputs = with pypkgs; [setuptools-scm];
```
