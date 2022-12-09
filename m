From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: use the same syntax than other packages
Date: Fri, 09 Dec 2022 19:31:07 +0000
Message-ID: <205300.rc1044783015@nixpkgs.nixlore.dev>
In-Reply-To: <205300.patch.265399284d52@nixpkgs.nixlore.dev>
References: <205300@nixpkgs.nixlore.dev> <205300.patch.265399284d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205300#discussion_r1044783015
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/python-packages.nix b/pkgs/tools/admin/azure-cli/python-packages.nix
> @@ -222,13 +222,8 @@ let
> [...]
> -        version = "6.0.1";
> -        src = old.src.override {
> -          inherit version;
> -          sha256 = "sha256-PPkQmUoBkJ8Su7h9G2/t8dVy/PT3uCYZjlf70fnY2vU=";
> -        };
> -      });
> +      azure-mgmt-msi = overrideAzureMgmtPackage super.azure-mgmt-msi "6.0.1" "zip"
> +        "sha256-PPkQmUoBkJ8Su7h9G2/t8dVy/PT3uCYZjlf70fnY2vU=";

I respect this comment https://github.com/NixOS/nixpkgs/pull/71797#discussion_r1044692955 so it should be ok
