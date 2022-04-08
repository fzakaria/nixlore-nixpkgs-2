From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: Switch to the new Quarkus version of Keycloak
Date: Fri, 08 Apr 2022 23:23:44 +0000
Message-ID: <167378.rc846536873@nixpkgs.nixlore.dev>
In-Reply-To: <167378.patch.ed30d3b02f56@nixpkgs.nixlore.dev>
References: <167378@nixpkgs.nixlore.dev> <167378.patch.ed30d3b02f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167378#discussion_r846536873
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/keycloak/default.nix b/pkgs/servers/keycloak/default.nix
> @@ -1,73 +1,81 @@
> [...]
> -    wrapProgram $out/bin/kcreg.sh --prefix PATH : ${jre}/bin
>    '';
> 
>    passthru = {
>      tests = nixosTests.keycloak;
> -    plugins = callPackage ./all-plugins.nix {};
> +    plugins = callPackage ./all-plugins.nix { };
> +    enabledPlugins = plugins;

I'm not seeing what impact `enabledPlugins` has?
