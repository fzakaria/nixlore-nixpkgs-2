From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-engineio: 3.x on python 3.9 Darwin broken
Date: Thu, 13 May 2021 17:49:16 +0000
Message-ID: <122500.rc631991413@nixpkgs.nixlore.dev>
In-Reply-To: <122500.patch.207ffd8ce2ee@nixpkgs.nixlore.dev>
References: <122500@nixpkgs.nixlore.dev> <122500.patch.207ffd8ce2ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122500#discussion_r631991413
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-engineio/3.nix b/pkgs/development/python-modules/python-engineio/3.nix
> @@ -63,5 +64,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/miguelgrinberg/python-engineio/";
>      license = with licenses; [ mit ];
>      maintainers = with maintainers; [ graham33 ];
> +    broken = stdenv.isDarwin && isPy39;  # See https://github.com/miguelgrinberg/python-socketio/issues/567

```suggestion
    broken = stdenv.isDarwin && (pythonAtLeast "3.9");  # See https://github.com/miguelgrinberg/python-socketio/issues/567
```
