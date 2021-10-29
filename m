From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searx: 1.0.0 -> 1.0.1
Date: Fri, 29 Oct 2021 01:58:03 +0000
Message-ID: <143121.rc738883616@nixpkgs.nixlore.dev>
In-Reply-To: <143121.rc737347563@nixpkgs.nixlore.dev>
References: <143121@nixpkgs.nixlore.dev> <143121.rc737347563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143121#discussion_r738883616
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/searx/default.nix b/pkgs/servers/web-apps/searx/default.nix
> @@ -59,6 +59,8 @@ toPythonModule (buildPythonApplication rec {
>    pythonImportsCheck = [ "searx" ];
>  
>    postInstall = ''
> +    # change default password (otherwise it wont run)
> +    sed -i 's/ultrasecretkey/'$RANDOM'/g' $out/lib/python*/site-packages/searx/settings.yml

What sandro means is that in nixpkgs there is also a module system that handles the running aspects of a package. It's basically a way to make a systemd service.
The module for searx is nixos/modules/services/networking/searx.nix
Any changes related to runtime config, should happen there, let me know if that makes sense.
