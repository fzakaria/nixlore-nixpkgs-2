From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport,teleport.client: 4.2.11 -> 5.1.2
Date: Fri, 08 Jan 2021 09:50:02 +0000
Message-ID: <108487.rc553844552@nixpkgs.nixlore.dev>
In-Reply-To: <108487.rc552598235@nixpkgs.nixlore.dev>
References: <108487@nixpkgs.nixlore.dev> <108487.rc552598235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108487#discussion_r553844552
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -19,26 +19,23 @@ buildGoPackage rec {
> [...]
> -    zip -q -A teleport
> -    popd
> -  '';
> +  # Reduce closure size for client machines
> +  outputs = [ "out" "client" ];
>  
> +  buildTargets = [ "full" ];
>    dontStrip = true;

I am not sure I can strip all binaries, the "teleport" binary contains some assests for the webapp and as the package was using `dontStrip` I wouldn't want to break the teleport server
