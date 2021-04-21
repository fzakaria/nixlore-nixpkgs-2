From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pyimpfuzzy: init at 0.5
Date: Wed, 21 Apr 2021 06:17:23 +0000
Message-ID: <120004.rc617229762@nixpkgs.nixlore.dev>
In-Reply-To: <120004.rc617120626@nixpkgs.nixlore.dev>
References: <120004@nixpkgs.nixlore.dev> <120004.rc617120626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120004#discussion_r617229762
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyimpfuzzy/default.nix b/pkgs/development/python-modules/pyimpfuzzy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "da9796df302db4b04a197128637f84988f1882f1e08fdd69bbf9fdc6cfbaf349";
> +  };
> +
> +  buildInputs = [
> +    pkgs.ssdeep

This is actually necessary, because the `ssdeep` Python module does not give us what we need:
```
impfuzzy_util.c:2:10: fatal error: fuzzy.h: No such file or directory
    2 | #include <fuzzy.h>
      |          ^~~~~~~~~
```
