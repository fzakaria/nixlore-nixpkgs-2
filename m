From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: remove old urbit; init at 1.20
Date: Mon, 20 Feb 2023 16:57:49 +0000
Message-ID: <216731.rc1112182590@nixpkgs.nixlore.dev>
In-Reply-To: <216731.r1306128526@nixpkgs.nixlore.dev>
References: <216731@nixpkgs.nixlore.dev> <216731.r1306128526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216731#discussion_r1112182590
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2551,6 +2551,8 @@ with pkgs;
>  
>    iqueue = callPackage ../development/libraries/iqueue { };
>  
> +  vere = callPackage ../misc/vere { };

What's the difference between https://github.com/urbit/urbit and https://github.com/urbit/vere?

Ideally, we don't have both in nixpkgs if they serve the same purpose. The urbit attrpath is currently broken, and it might be more user-friendly to put this at that attrpath, since it provides that binary. Or perhaps say "urbit = vere;" in all-packages and remove the urbit expression.
