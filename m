From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruvbox-dark-gtk: init at 1.0.1, gruvbox-dark-icons-gtk: init at 1.0.0
Date: Fri, 29 Jan 2021 08:56:06 +0000
Message-ID: <109585.rc566668725@nixpkgs.nixlore.dev>
In-Reply-To: <109585.rc565597464@nixpkgs.nixlore.dev>
References: <109585@nixpkgs.nixlore.dev> <109585.rc565597464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109585#discussion_r566668725
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20322,6 +20322,10 @@ in
>  
>    greybird = callPackage ../data/themes/greybird { };
>  
> +  gruvbox-dark-gtk = callPackage ../data/themes/gruvbox-dark-gtk { };
> +
> +  gruvbox-dark-icons-gtk = callPackage ../data/icons/gruvbox-dark-icons-gtk { };

When trying out your changes I was getting an error saying `error: undefined variable 'plasma5Packages' at ...`

I looked around in the file and found that the line which other packages used was `inherit (kdeFrameworks) breeze-icons`. I tried using that instead, and it seems to work.
