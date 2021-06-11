From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyathena: init at 2.3.0
Date: Fri, 11 Jun 2021 11:39:27 +0000
Message-ID: <126085.rc649909391@nixpkgs.nixlore.dev>
In-Reply-To: <126085.rc648192923@nixpkgs.nixlore.dev>
References: <126085@nixpkgs.nixlore.dev> <126085.rc648192923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126085#discussion_r649909391
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyathena/default.nix b/pkgs/development/python-modules/pyathena/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "08fl653yayvqi991zvcai5ifcxwy9ip6xh0cr3lbimggjnjgwsl5";
> +  };
> +
> +  checkInputs = [
> +    sqlalchemy

We worked through the tests extensively and tried to enable them. It seems that 1. it is a lot of brittle work 2. most of them won't work because of missing AWS access during `checkPhase`, so we're better off disabling them completely.
