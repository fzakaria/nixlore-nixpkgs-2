From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Thu, 31 Dec 2020 22:19:55 +0000
Message-ID: <105877.rc550699214@nixpkgs.nixlore.dev>
In-Reply-To: <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r550699214
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/autosubst/default.nix b/pkgs/development/coq-modules/autosubst/default.nix
> @@ -1,33 +1,25 @@
> [...]
> -    url = "git://github.com/uds-psl/autosubst.git";
> -    rev = "1c3bb3bbf5477e3b33533a0fc090399f45fe3034";
> -    sha256 = "06pcjbngzwqyncvfwzz88j33wvdj9kizxyg5adp7y6186h8an341";
> -  };
> -
> -  buildInputs = [ coq ];
> -  propagatedBuildInputs = [ mathcomp ];
> +{ stdenv, lib, mkCoqDerivation, fetchgit, coq, mathcomp, version ? null }:

```suggestion
{ lib, mkCoqDerivation, fetchgit, coq, mathcomp, version ? null }:
```
