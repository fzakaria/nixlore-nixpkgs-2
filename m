From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add implemetations of open_memstream/fmemopen to be used on BSDs
Date: Tue, 24 Aug 2021 22:02:56 +0000
Message-ID: <135525.rc695247999@nixpkgs.nixlore.dev>
In-Reply-To: <135525.patch.66f3da43f9bf@nixpkgs.nixlore.dev>
References: <135525@nixpkgs.nixlore.dev> <135525.patch.66f3da43f9bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135525#discussion_r695247999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/memstream/default.nix b/pkgs/development/libraries/memstream/default.nix
> @@ -0,0 +1,43 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation {
> +  pname = "memstream";
> +  version = "0.1";
> +
> +  src = fetchurl {
> +    url = "https://piumarta.com/software/memstream/memstream-0.1.tar.gz";

```suggestion
stdenv.mkDerivation rec {
  pname = "memstream";
  version = "0.1";

  src = fetchurl {
    url = "https://piumarta.com/software/memstream/memstream-${version}.tar.gz";
```
