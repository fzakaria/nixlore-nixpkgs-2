From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 5.2.1 -> 6.1.2
Date: Sun, 25 Apr 2021 15:50:28 +0000
Message-ID: <120224.rc619836332@nixpkgs.nixlore.dev>
In-Reply-To: <120224.rc619788230@nixpkgs.nixlore.dev>
References: <120224@nixpkgs.nixlore.dev> <120224.rc619788230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120224#discussion_r619836332
X-GitHub-Login: justinas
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

Genuinely do not know, but added the wrapper just in case.
