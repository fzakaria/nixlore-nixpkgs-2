From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Sun, 31 Oct 2021 10:54:15 +0000
Message-ID: <142153.rc739792726@nixpkgs.nixlore.dev>
In-Reply-To: <142153.r793692753@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev> <142153.r793692753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#discussion_r739792726
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hug/default.nix b/pkgs/development/python-modules/hug/default.nix
> @@ -6,6 +6,16 @@
>  , mock
>  , numpy
>  }:
> +let
> +  falcon' = falcon.overridePythonAttrs (oldAttrs: rec {

Hug might actually work with the current version of falcon. Please instead try to `substituteInPlace` the version constraint in hug's setup.py. Something like this:
```nix


  postPatch = ''
    substituteInPlace setup.py \
      --replace "==" ">="
  '';
```
