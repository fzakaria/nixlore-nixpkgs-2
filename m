From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.urwid: disable tests for pythons < 3
Date: Sun, 23 Aug 2020 18:22:12 +0000
Message-ID: <95339.rc475249665@nixpkgs.nixlore.dev>
In-Reply-To: <95339.patch.0f5332c2338a@nixpkgs.nixlore.dev>
References: <95339@nixpkgs.nixlore.dev> <95339.patch.0f5332c2338a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95339#discussion_r475249665
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urwid/default.nix b/pkgs/development/python-modules/urwid/default.nix
> @@ -9,6 +9,8 @@ buildPythonPackage rec {
>      sha256 = "09nmi2nmvpcmbh3w3fb0dn0c7yp7r20i5pfcr6q722xh6mp8cw3q";
>    };
>  
> +  # tests fail in python2
> +  doCheck = pythonAtLeast "3.0";

do you mind adding:
```
  pythonImportsCheck = [ "urwid" ];
```
and then I can close mine  #96104
