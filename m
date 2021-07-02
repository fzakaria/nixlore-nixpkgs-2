From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.certifi: init at 2019.11.28
Date: Fri, 02 Jul 2021 09:23:33 +0000
Message-ID: <127453.rc662872665@nixpkgs.nixlore.dev>
In-Reply-To: <127453.patch.ada27b88e23e@nixpkgs.nixlore.dev>
References: <127453@nixpkgs.nixlore.dev> <127453.patch.ada27b88e23e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127453#discussion_r662872665
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certifi/python2.nix b/pkgs/development/python-modules/certifi/python2.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +in buildPythonPackage rec {
> +  pname = "certifi";
> +  inherit (certifi) version;
> +
> +  src = fetchPypi {
> +    version = "2019.11.28";
> +    inherit pname;

Please use the original version:

```suggestion
  version = "2019.11.28";

  src = fetchPypi {
    inherit pname version;
```
