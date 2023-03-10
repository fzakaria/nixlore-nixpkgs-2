From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pydantic: fix build with libxcrypt
Date: Fri, 10 Mar 2023 18:32:39 +0000
Message-ID: <202262.rc1132736360@nixpkgs.nixlore.dev>
In-Reply-To: <202262.patch.dd3185a90e49@nixpkgs.nixlore.dev>
References: <202262@nixpkgs.nixlore.dev> <202262.patch.dd3185a90e49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202262#discussion_r1132736360
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
> @@ -48,6 +49,10 @@ buildPythonPackage rec {
>      sed -i '/flake8/ d' Makefile
>    '';
>  
> +  buildInputs = [ ] ++ lib.optionals (pythonOlder "3.9") [

```suggestion
  buildInputs = lib.optionals (pythonOlder "3.9") [
```
