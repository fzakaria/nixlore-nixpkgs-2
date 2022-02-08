From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivebox: refactor and fix
Date: Tue, 08 Feb 2022 22:56:29 +0000
Message-ID: <158704.rc802128775@nixpkgs.nixlore.dev>
In-Reply-To: <158704.patch.fa756c83f3ab@nixpkgs.nixlore.dev>
References: <158704@nixpkgs.nixlore.dev> <158704.patch.fa756c83f3ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158704#discussion_r802128775
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archivebox/default.nix b/pkgs/applications/misc/archivebox/default.nix
> @@ -1,42 +1,35 @@
> [...]
>  
> -buildPythonApplication rec {
> +python.pkgs.buildPythonApplication rec {
>    pname = "archivebox";
>    version = "0.6.2";
>  
> -  src = fetchPypi {
> +  src = python3.pkgs.fetchPypi {

```suggestion
  src = python.pkgs.fetchPypi {
```
