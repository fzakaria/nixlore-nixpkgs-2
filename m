From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs/development: switch to fetchFromGitHub part 1
Date: Sat, 30 Oct 2021 17:26:23 +0000
Message-ID: <143835.rc739678665@nixpkgs.nixlore.dev>
In-Reply-To: <143835.rc739675994@nixpkgs.nixlore.dev>
References: <143835@nixpkgs.nixlore.dev> <143835.rc739675994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143835#discussion_r739678665
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside/default.nix b/pkgs/development/python-modules/pyside/default.nix
> @@ -1,14 +1,15 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/PySide/PySide/archive/${version}.tar.gz";
> -    sha256 = "90f2d736e2192ac69e5a2ac798fce2b5f7bf179269daa2ec262986d488c3b0f7";
> +  src = fetchFromGitHub {
> +    owner = "PySide";
> +    repo = "PySide";
> +    rev = version;
> +    sha256 = "sha256-1s62HJriWWEik0maLqQP1EQeYzrQ6icYPRaYqShqGj0=";

```
source> trying https://github.com/PySide/PySide/archive/1.2.4.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100   120  100   120    0     0    111      0  0:00:01  0:00:01 --:--:--   111
source> 100 3813k    0 3813k    0     0   194k      0 --:--:--  0:00:19 --:--:--  170k
source> unpacking source archive /build/1.2.4.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/8nyp204iy5pj88kjx371l3qbwakmppx7-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-14XbihJRMk9WaeK6NUBV/4OMFZF8EBIJgEJEaCU8Ecg=
error: 1 dependencies of derivation '/nix/store/ihyf5hpmjskcffqr7d0shayxz2zhqfjw-python3.9-pyside-1.2.4.drv' failed to build
```
