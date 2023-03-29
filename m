From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meraki: init at 1.30.0
Date: Wed, 29 Mar 2023 18:18:26 +0000
Message-ID: <222268.rc1152326407@nixpkgs.nixlore.dev>
In-Reply-To: <222268.r1363707971@nixpkgs.nixlore.dev>
References: <222268@nixpkgs.nixlore.dev> <222268.r1363707971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222268#discussion_r1152326407
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9295,6 +9295,8 @@ with pkgs;
>  
>    memtester = callPackage ../tools/system/memtester { };
>  
> +  meraki = python3Packages.callPackage ../development/python-modules/meraki { };

Put this in `pkgs/top-level/python-modules.nix` instead. If you really want it at the top-level pkgs (e.g. if it provides a CLI), than you can `inherit (python3Packages) meraki;` here after adding it to the other file
