From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hid-nintendo: init at 3.1
Date: Thu, 07 Jan 2021 12:02:56 +0000
Message-ID: <108348.rc553286470@nixpkgs.nixlore.dev>
In-Reply-To: <108348.patch.1c1e51ce318c@nixpkgs.nixlore.dev>
References: <108348@nixpkgs.nixlore.dev> <108348.patch.1c1e51ce318c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108348#discussion_r553286470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18609,6 +18609,8 @@ in
>  
>      gcadapter-oc-kmod = callPackage ../os-specific/linux/gcadapter-oc-kmod { };
>  
> +    hid-nintendo = if builtins.elem kernel.version ["libre" "4.4" "4.9"] then null else callPackage ../os-specific/linux/hid-nintendo { };

Please do not overwrite it with null which causes eval error. Broken should cover it.
