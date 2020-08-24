From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.swspotify: init at 1.2.1, swaglyrics: init at 1.2.2
Date: Mon, 24 Aug 2020 01:08:55 +0000
Message-ID: <96051.rc475294384@nixpkgs.nixlore.dev>
In-Reply-To: <96051.patch.05acbd367214@nixpkgs.nixlore.dev>
References: <96051@nixpkgs.nixlore.dev> <96051.patch.05acbd367214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96051#discussion_r475294384
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swspotify/default.nix b/pkgs/development/python-modules/swspotify/default.nix
> @@ -11,7 +11,11 @@ buildPythonPackage rec {
> [...]
>    propagatedBuildInputs = with python3.pkgs; [
>      requests flask-cors dbus-python
> -  ];
> +  ] ++ lib.optionals stdenv.isDarwin [ python27Packages.pyobjc ];
> +  
> +  preConfigure = ''
> +    substituteInPlace setup.py --replace 'requests>=2.24.0' 'requests>=2.23.0'
> +  '';

if you want to follow semver, which requests does
```suggestion
  postPatch = ''
    substituteInPlace setup.py \
      --replace 'requests>=2.24.0' 'requests~=2.23'
  '';
```
