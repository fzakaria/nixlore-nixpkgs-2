From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mongodb-6_0: init at 6.0.1
Date: Mon, 12 Sep 2022 10:38:48 +0000
Message-ID: <190548.rc968255589@nixpkgs.nixlore.dev>
In-Reply-To: <190548.rc967913664@nixpkgs.nixlore.dev>
References: <190548@nixpkgs.nixlore.dev> <190548.rc967913664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190548#discussion_r968255589
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -121,7 +174,10 @@ in stdenv.mkDerivation rec {
>      runHook postInstallCheck
>    '';
>  
> -  installTargets = if (versionAtLeast version "4.4") then "install-core" else "install";
> +  installTargets =
> +    if (versionAtLeast version "6.0") then "install-devcore"

We can't they changed default name during version it seems. We can have a slimmer mongo v5 with different target but don't know if people were relying on it so didn't changed the name.
