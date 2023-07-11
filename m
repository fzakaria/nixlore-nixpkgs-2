From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] module system: Clean up and improve an error message
Date: Tue, 11 Jul 2023 11:12:44 +0000
Message-ID: <242812.rc1259584053@nixpkgs.nixlore.dev>
In-Reply-To: <242812.patch.8014460c4dbf@nixpkgs.nixlore.dev>
References: <242812@nixpkgs.nixlore.dev> <242812.patch.8014460c4dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242812#discussion_r1259584053
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -539,59 +539,74 @@ let
> [...]
> +              )
> +            options);
> +
> +      # The root of any module definition must be an attrset.
> +      checkedConfigs =
> +        assert
> +          lib.all
> +            (c:

This is called `module` in the other functions, which seems like a really bad name for something that's only remotely module-like.
I've scoped out renaming more of it because I think we should first get our definitions straight and then rename it everywhere. Meanwhile, I can't approve of `module` so I just called it `c` for config.
