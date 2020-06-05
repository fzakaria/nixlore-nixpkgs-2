From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Fri, 05 Jun 2020 20:34:41 +0000
Message-ID: <89493.rc436151699@nixpkgs.nixlore.dev>
In-Reply-To: <89493.rc435589340@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev> <89493.rc435589340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#discussion_r436151699
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wait-for-it/default.nix b/pkgs/tools/networking/wait-for-it/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, lib, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "wait-for-it";

Agreed, but changed to
```
  pname = "wait-for-it-unstable";
  version = "2020-02-05";
```
so that it matches the Nix notion of derivation name/version:
```
nix-repl> builtins.parseDrvName "wait-for-it-unstable-2020-02-05"
{ name = "wait-for-it-unstable"; version = "2020-02-05"; }
```
