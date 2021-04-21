From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pyimpfuzzy: init at 0.5
Date: Wed, 21 Apr 2021 06:19:54 +0000
Message-ID: <120004.rc617230923@nixpkgs.nixlore.dev>
In-Reply-To: <120004.rc617120626@nixpkgs.nixlore.dev>
References: <120004@nixpkgs.nixlore.dev> <120004.rc617120626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120004#discussion_r617230923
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

Though if there's a better way to do this, I'm all ears.

I don't know if `ssdeep` as an input and then `callPackage ..../pyimfuzzy { inherit (pkgs) ssdeep; };` is any better, though.
