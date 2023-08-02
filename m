From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.txtai: init at 5.5.1
Date: Wed, 02 Aug 2023 05:17:13 +0000
Message-ID: <246489.rc1281405578@nixpkgs.nixlore.dev>
In-Reply-To: <246489.rc1280523469@nixpkgs.nixlore.dev>
References: <246489@nixpkgs.nixlore.dev> <246489.rc1280523469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246489#discussion_r1281405578
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +, xmltodict
> +# native check inputs
> +, unittestCheckHook
> +}:
> +let
> +  version = "5.5.1";
> +  api = [ aiohttp fastapi uvicorn ];
> +  # cloud = [ apache-libcloud ];

> if someone tries to use it, they will run into an unexpected error.

I toyed with using `throw` or `abort`, but I couldn't get it to work. I prefer hexa's suggestion, but it's not a huge issue to me if you think that error is too big of a problem.
