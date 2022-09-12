From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mongodb-6_0: init at 6.0.1
Date: Mon, 12 Sep 2022 10:58:12 +0000
Message-ID: <190548.rc968271839@nixpkgs.nixlore.dev>
In-Reply-To: <190548.rc967913664@nixpkgs.nixlore.dev>
References: <190548@nixpkgs.nixlore.dev> <190548.rc967913664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190548#discussion_r968271839
X-GitHub-Login: pacien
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

The `mongo` executable used in the tests (and useful on its own) moved to
`install-devcore` in 6.0.

Those are moving targets :)
