From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ihatemoney: fix build
Date: Sun, 23 Jan 2022 20:41:55 +0000
Message-ID: <156350.rc790328624@nixpkgs.nixlore.dev>
In-Reply-To: <156350.patch.177f8cac9bd9@nixpkgs.nixlore.dev>
References: <156350@nixpkgs.nixlore.dev> <156350.patch.177f8cac9bd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156350#discussion_r790328624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ihatemoney/default.nix b/pkgs/development/python-modules/ihatemoney/default.nix
> @@ -103,47 +78,41 @@ buildPythonPackage rec {
> [...]
> +    # https://github.com/spiral-project/ihatemoney/pull/912
>      substituteInPlace setup.cfg --replace "Flask-WTF>=0.14.3,<1" "Flask-WTF>=0.14.3,<2"
> +    # https://github.com/spiral-project/ihatemoney/pull/986
> +    substituteInPlace setup.cfg --replace "SQLAlchemy>=1.3.0,<1.4" "SQLAlchemy>=1.3.0,<1.5"
> +    # enabled by the patch above, remove on next release
> +    substituteInPlace setup.cfg --replace "WTForms>=2.3.1,<2.4" "WTForms"
> +
>    '';

```suggestion
    substituteInPlace setup.cfg \
      --replace "Flask-WTF>=0.14.3,<1" "Flask-WTF>=0.14.3,<2" \
      --replace "SQLAlchemy>=1.3.0,<1.4" "SQLAlchemy>=1.3.0,<1.5" \
      --replace "WTForms>=2.3.1,<2.4" "WTForms"
  '';
```
super common to do in python and doing it with patches is discouraged because they easily break.
