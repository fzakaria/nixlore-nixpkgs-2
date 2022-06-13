From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dev mysql connector
Date: Mon, 13 Jun 2022 08:06:56 +0000
Message-ID: <177189.rc895438319@nixpkgs.nixlore.dev>
In-Reply-To: <177189.rc894796640@nixpkgs.nixlore.dev>
References: <177189@nixpkgs.nixlore.dev> <177189.rc894796640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177189#discussion_r895438319
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mysql-connector/default.nix b/pkgs/development/python-modules/mysql-connector/default.nix
> @@ -43,8 +44,11 @@ buildPythonPackage rec {
>    # Tests require a running MySQL instance
>    doCheck = false;
>  
> +  nativeBuildInputs = lib.optionals stdenv.isDarwin [
> +    gcc

I'm always a bit nervous with distro-specific patches. I hope the patch will eventually be merged upstream, otherwise we have to deal with conflicts in the future.
