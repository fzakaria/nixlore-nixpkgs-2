From: "TheDelus" <TheDelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.black: 19.10b0 -> 20.8b1
Date: Thu, 24 Sep 2020 07:50:52 +0000
Message-ID: <96456.rc494109330@nixpkgs.nixlore.dev>
In-Reply-To: <96456.rc478403859@nixpkgs.nixlore.dev>
References: <96456@nixpkgs.nixlore.dev> <96456.rc478403859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96456#discussion_r494109330
X-GitHub-Login: TheDelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -23,14 +23,19 @@ buildPythonPackage rec {
>  
>    # Don't know why these tests fails
>    # Disable test_expression_diff, because it fails on darwin
> +  # Disable Primer* tests because they depend on black beeing in PATH

Sorry for the late reply. Since I'm fairly new to the nix world I'm not sure how to do this. Something like 
```
  preCheck = ''
    export PATH=${black}
  '';
```
will obviously not work
