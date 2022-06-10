From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dev mysql connector
Date: Fri, 10 Jun 2022 18:27:48 +0000
Message-ID: <177189.rc894796640@nixpkgs.nixlore.dev>
In-Reply-To: <177189.patch.19c10d9c38ed@nixpkgs.nixlore.dev>
References: <177189@nixpkgs.nixlore.dev> <177189.patch.19c10d9c38ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177189#discussion_r894796640
X-GitHub-Login: jonringer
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

I'm not a big fan of this, I made  #177198 to solve this in a more correct way
