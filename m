From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.optionalAttrs instead of 'then {}'
Date: Tue, 06 Jun 2023 19:19:05 +0000
Message-ID: <235924.rc1220190522@nixpkgs.nixlore.dev>
In-Reply-To: <235924.patch.ed3b102d1e51@nixpkgs.nixlore.dev>
References: <235924@nixpkgs.nixlore.dev> <235924.patch.ed3b102d1e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235924#discussion_r1220190522
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/tlc/default.nix b/pkgs/development/coq-modules/tlc/default.nix
> @@ -23,9 +23,7 @@
>      maintainers = [ maintainers.vbgl ];
>    };
>  }).overrideAttrs (x:
> -  if lib.versionAtLeast x.version "20210316"
> -  then {}
> -  else {
> +  lib.optionalAttrs (!(lib.versionAtLeast x.version "20210316")) {

```suggestion
  lib.optionalAttrs (lib.versionOlder x.version "20210316") {
```
