From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cockpit: 284 -> 287 + update script
Date: Thu, 16 Mar 2023 12:45:54 +0000
Message-ID: <221188.rc1138601841@nixpkgs.nixlore.dev>
In-Reply-To: <221188.rc1138582264@nixpkgs.nixlore.dev>
References: <221188@nixpkgs.nixlore.dev> <221188.rc1138582264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221188#discussion_r1138601841
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -215,7 +221,10 @@ stdenv.mkDerivation rec {
>      npm run stylelint
>    '';
>  
> -  passthru.tests = { inherit (nixosTests) cockpit; };
> +  passthru = {
> +    tests = { inherit (nixosTests) cockpit; };
> +    updateScript = ./update.sh;

I didn't know about that

BTW, this bot is a bit obscure IMO, so I wanted to be a bit more explicit about the update behavior.
