From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchfiles: substitute version for distinfo
Date: Sat, 25 Jun 2022 10:07:39 +0000
Message-ID: <178900.rc906663980@nixpkgs.nixlore.dev>
In-Reply-To: <178900.patch.2eb822bc6531@nixpkgs.nixlore.dev>
References: <178900@nixpkgs.nixlore.dev> <178900.patch.2eb822bc6531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178900#discussion_r906663980
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/watchfiles/default.nix b/pkgs/development/python-modules/watchfiles/default.nix
> @@ -60,6 +60,10 @@ buildPythonPackage rec {
>      cd tests
>    '';
>  
> +  postUnpack = ''

```suggestion
  postPatch = ''
```

and move it up between cargoDeps and NativeBuildInputs so we we follow the chronological ordering of how the package is built.
