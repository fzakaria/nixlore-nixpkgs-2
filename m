From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbrelay: init at 0.9
Date: Sun, 10 Apr 2022 19:11:35 +0000
Message-ID: <166321.rc846829094@nixpkgs.nixlore.dev>
In-Reply-To: <166321.patch.6a5b83906950@nixpkgs.nixlore.dev>
References: <166321@nixpkgs.nixlore.dev> <166321.patch.6a5b83906950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166321#discussion_r846829094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbrelay/daemon.nix b/pkgs/os-specific/linux/usbrelay/daemon.nix
> @@ -0,0 +1,37 @@
> [...]
> +let
> +  python = python3.withPackages (ps: with ps; [ usbrelay-py paho-mqtt ]);
> +in
> +# This is a separate derivation, not just an additional output of
> +# usbrelay, because otherwise, we have cyclic dependency between
> +# usbrelay (default.nix) and the python module (python.nix).
> +stdenv.mkDerivation
> +rec {

```suggestion
stdenv.mkDerivation rec {
```
