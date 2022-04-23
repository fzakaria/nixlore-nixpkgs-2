From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libsixel: init at 1.10.3
Date: Sat, 23 Apr 2022 18:50:08 +0000
Message-ID: <150911.rc857009684@nixpkgs.nixlore.dev>
In-Reply-To: <150911.patch.87c5e90ab72d@nixpkgs.nixlore.dev>
References: <150911@nixpkgs.nixlore.dev> <150911.patch.87c5e90ab72d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150911#discussion_r857009684
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libsixel/default.nix b/pkgs/development/python-modules/libsixel/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  version = libsixel.version;
> +  pname = "libsixel";
> +
> +  src = libsixel.src;
> +  sourceRoot = "source/python";

To avoid issues if other package uses different src urls
```suggestion
  sourceRoot = "${src.name}/python";
```
