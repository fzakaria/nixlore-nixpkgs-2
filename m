From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.websockify: disabled a broken test on darwin
Date: Thu, 11 May 2023 19:29:26 +0000
Message-ID: <231304.rc1191605140@nixpkgs.nixlore.dev>
In-Reply-To: <231304.patch.ed99c08d7994@nixpkgs.nixlore.dev>
References: <231304@nixpkgs.nixlore.dev> <231304.patch.ed99c08d7994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231304#discussion_r1191605140
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/websockify/default.nix b/pkgs/development/python-modules/websockify/default.nix
> @@ -36,6 +36,12 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabledTests = [

```suggestion
  disabledTests = lib.optionals stdenv.isDarwin [
```
