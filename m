From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cockpit: 284 -> 287 + update script
Date: Thu, 16 Mar 2023 12:31:19 +0000
Message-ID: <221188.rc1138582264@nixpkgs.nixlore.dev>
In-Reply-To: <221188.patch.c1c722b6b338@nixpkgs.nixlore.dev>
References: <221188@nixpkgs.nixlore.dev> <221188.patch.c1c722b6b338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221188#discussion_r1138582264
X-GitHub-Login: SuperSandro2000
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

```suggestion
```
the bot will use nix-update which does the same thing
