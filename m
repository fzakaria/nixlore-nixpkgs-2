From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyathena: init at 2.3.0
Date: Wed, 09 Jun 2021 14:47:54 +0000
Message-ID: <126085.rc648385530@nixpkgs.nixlore.dev>
In-Reply-To: <126085.rc648192923@nixpkgs.nixlore.dev>
References: <126085@nixpkgs.nixlore.dev> <126085.rc648192923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126085#discussion_r648385530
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

Tests depend on a working AWS athena instance, it seems: https://github.com/laughingman7743/PyAthena/#testing

Short of mocking it, I'd just leave out tests, and replace with a comment.
