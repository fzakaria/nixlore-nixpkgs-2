From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: teach gen-deps.py script to update Cargo.lock
Date: Sun, 16 Apr 2023 11:02:10 +0000
Message-ID: <226379.rc1167826238@nixpkgs.nixlore.dev>
In-Reply-To: <226379.patch.15e799439be2@nixpkgs.nixlore.dev>
References: <226379@nixpkgs.nixlore.dev> <226379.patch.15e799439be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226379#discussion_r1167826238
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/gen-deps.py b/pkgs/applications/version-management/sapling/gen-deps.py
> @@ -1,18 +1,47 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i python3 -p "python3.withPackages (ps: with ps; [ requests ])"
> +#!nix-shell -i python3 -p cargo -p "python3.withPackages (ps: with ps; [ requests ])"

I dont think you need that second `-p`
