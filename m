From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searx: 1.0.0 -> 1.0.1
Date: Wed, 27 Oct 2021 11:05:28 +0000
Message-ID: <143121.rc737353967@nixpkgs.nixlore.dev>
In-Reply-To: <143121.rc737347563@nixpkgs.nixlore.dev>
References: <143121@nixpkgs.nixlore.dev> <143121.rc737347563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143121#discussion_r737353967
X-GitHub-Login: L-as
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

This is undesirable actually, because every time you build the derivation you would get a different output. I recommend setting it to a static value that you might have generated randomly and then inlined in the Nix code.
