From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.swspotify: init at 1.2.1, swaglyrics: init at 1.2.2
Date: Mon, 24 Aug 2020 03:38:54 +0000
Message-ID: <96051.rc475325030@nixpkgs.nixlore.dev>
In-Reply-To: <96051.patch.05acbd367214@nixpkgs.nixlore.dev>
References: <96051@nixpkgs.nixlore.dev> <96051.patch.05acbd367214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96051#discussion_r475325030
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swspotify/default.nix b/pkgs/development/python-modules/swspotify/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0mrrg3zcm2ppxxzcva8nbyj1dkcplif4a88mvapphfd91a1d521q";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    requests flask-cors dbus-python
> +  ];

when in `python-modules` do not inherit from python3, as this will always be `python38` and you will have interpreter version issues.

instead, import each python package individually
```suggestion
  propagatedBuildInputs = [
    requests flask-cors dbus-python
  ];
```
