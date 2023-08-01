From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.txtai: init at 5.5.1
Date: Tue, 01 Aug 2023 14:46:43 +0000
Message-ID: <246489.rc1280757190@nixpkgs.nixlore.dev>
In-Reply-To: <246489.rc1280523469@nixpkgs.nixlore.dev>
References: <246489@nixpkgs.nixlore.dev> <246489.rc1280523469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246489#discussion_r1280757190
X-GitHub-Login: happysalada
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

I'm happy to add a todo, but I don't think it's a good idea to add cloud optional dependency without the only dependency. if someone tries to use it, they will run into an unexpected error.
if they notice that the cloud optional dependency is missing and they check into the module, they will understand what needs to be done.
