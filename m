From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 5.2.1 -> 6.1.2
Date: Sun, 25 Apr 2021 10:03:10 +0000
Message-ID: <120224.rc619788230@nixpkgs.nixlore.dev>
In-Reply-To: <120224.patch.8e2d3f941e28@nixpkgs.nixlore.dev>
References: <120224@nixpkgs.nixlore.dev> <120224.patch.8e2d3f941e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120224#discussion_r619788230
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -46,6 +45,10 @@ buildGoPackage rec {
> [...]
>    buildTargets = [ "full" ];
>  
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +
>    postInstall = ''
>      install -Dm755 -t $client/bin $out/bin/tsh

OOI is it deliberate that only the $out variant gets xdg-utils on its path?
