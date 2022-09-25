From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seqtk: init at 1.3
Date: Sun, 25 Sep 2022 23:05:05 +0000
Message-ID: <189674.rc979472740@nixpkgs.nixlore.dev>
In-Reply-To: <189674.patch.2beb26b45be7@nixpkgs.nixlore.dev>
References: <189674@nixpkgs.nixlore.dev> <189674.patch.2beb26b45be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189674#discussion_r979472740
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/seqtk/default.nix b/pkgs/applications/science/biology/seqtk/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, zlib
> +, libdeflate
> +, isa-l
> +}:
> +
> +gccStdenv.mkDerivation rec {

First, you should put `gccStdenv` among the arguments.
Second, the best way should be setting `stdenv = gccStdenv` in all-packages.nix.

Third, this is now irrelevant because of `CC=cc` setting:

```suggestion
stdenv.mkDerivation rec {
```
