From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searx: 1.0.0 -> 1.0.1
Date: Fri, 29 Oct 2021 09:31:18 +0000
Message-ID: <143121.rc739081722@nixpkgs.nixlore.dev>
In-Reply-To: <143121.rc737347563@nixpkgs.nixlore.dev>
References: <143121@nixpkgs.nixlore.dev> <143121.rc737347563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143121#discussion_r739081722
X-GitHub-Login: coderofsalvation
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

Is it a correct observation, that `nixos/modules/services/networking/searx.nix` is not used when calling `nix-collect-garbage && nix-shell -p searx --command searx-run`? 
(this was actually my usecase)
