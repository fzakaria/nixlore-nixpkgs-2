From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utahfs: init at 1.0
Date: Fri, 03 Jul 2020 18:12:55 +0000
Message-ID: <91060.rc449675037@nixpkgs.nixlore.dev>
In-Reply-To: <91060.patch.cd31f0d503e6@nixpkgs.nixlore.dev>
References: <91060@nixpkgs.nixlore.dev> <91060.patch.cd31f0d503e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91060#discussion_r449675037
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26839,4 +26839,6 @@ in
>    vpsfree-client = callPackage ../tools/virtualization/vpsfree-client {};
>  
>    gpio-utils = callPackage ../os-specific/linux/kernel/gpio-utils.nix { };
> +
> +  utahfs = callPackage ../applications/networking/utahfs { };

Please, don't add to the end of the file. Instead, I suggest you locate an appropriate section (e.g. using `grep '###' pkgs/top-level/all-packages.nix`, probably `### TOOLS` or `### APPLICATIONS`) and insert your attribute according to the alphabetic order. This should also make merge conflicts unlikely.
