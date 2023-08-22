From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/image/repart: Fix stripNixStorePrefix
Date: Tue, 22 Aug 2023 11:52:14 +0000
Message-ID: <250738.rc1301527351@nixpkgs.nixlore.dev>
In-Reply-To: <250738.patch.3eb0214551f0@nixpkgs.nixlore.dev>
References: <250738@nixpkgs.nixlore.dev> <250738.patch.3eb0214551f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250738#discussion_r1301527351
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/amend-repart-definitions.py b/nixos/modules/image/amend-repart-definitions.py
> @@ -53,7 +53,7 @@ def add_closure_to_definition(
>  
>              source = Path(line.strip())
>              target = str(source.relative_to("/nix/store/"))
> -            target = f":{target}" if strip_nix_store_prefix else ""
> +            target = f":/{target}" if strip_nix_store_prefix else ""

Are you sure this is correct? Maybe we can add a test that actually does the stripping.
