From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awslimitchecker: init at 12.0.0
Date: Sun, 17 Oct 2021 07:10:19 +0000
Message-ID: <141518.rc730366982@nixpkgs.nixlore.dev>
In-Reply-To: <141518.rc730291640@nixpkgs.nixlore.dev>
References: <141518@nixpkgs.nixlore.dev> <141518.rc730291640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141518#discussion_r730366982
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awslimitchecker/default.nix b/pkgs/tools/admin/awslimitchecker/default.nix
> @@ -0,0 +1,58 @@
> +{ pkgs, lib, python3, fetchFromGitHub }:
> +
> +with pkgs; python3.pkgs.buildPythonApplication rec {

Even simpler:

```suggestion
{ lib, python3Packages, fetchFromGitHub }:

python3Packages.buildPythonApplication rec {
```

This lets us retain the build and check inputs lines as below without change.
