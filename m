From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdiff-backup: 2.0.5 -> 2.2.5
Date: Sat, 26 Aug 2023 12:33:28 +0000
Message-ID: <250370.rc1306432050@nixpkgs.nixlore.dev>
In-Reply-To: <250370.rc1305871654@nixpkgs.nixlore.dev>
References: <250370@nixpkgs.nixlore.dev> <250370.rc1305871654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250370#discussion_r1306432050
X-GitHub-Login: nadir-ishiguro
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

That makes sense. Reverted to the original formatting, removed `librsync` from `buildInputs` and `pyyaml` from `nativeBuildInputs`.

Also realized I have to really learn how to properly make changes to a running pull request. That whole force pushing saga is pretty embarrassing.
