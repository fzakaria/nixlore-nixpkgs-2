From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rstcheck: init at 3.3.1
Date: Sat, 23 Jan 2021 12:23:24 +0000
Message-ID: <110553.rc563146543@nixpkgs.nixlore.dev>
In-Reply-To: <110553.patch.627314541dee@nixpkgs.nixlore.dev>
References: <110553@nixpkgs.nixlore.dev> <110553.patch.627314541dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110553#discussion_r563146543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6794,6 +6794,8 @@ in {
>    else
>      callPackage ../development/python-modules/rsa/4_0.nix { };
>  
> +  rstcheck = callPackage ../development/python-modules/rstcheck { buildPythonPackage = pkgs.python3Packages.buildPythonPackage; inherit (pkgs) docutils; };

```suggestion
  rstcheck = callPackage ../development/python-modules/rstcheck {
    inherit (pkgs) docutils;
  };
```

If you want to limit it to python3 please use my above suggestion.
