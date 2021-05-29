From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd 2.095.1 -> 2.096.1
Date: Sat, 29 May 2021 19:06:41 +0000
Message-ID: <124758.c850884383@nixpkgs.nixlore.dev>
In-Reply-To: <124758@nixpkgs.nixlore.dev>
References: <124758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124758#issuecomment-850884383
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean that the user should be able to override top-level `dmd` directly instead of having to `callPackage <nixpkgs>/pkgs/development/compilers/dmd/sourcebuild.nix`? I can make the "default" case in `default.nix` to `callPackage ./sourcebuild` without default hashes instead of aborting if you want.

A Nix user with a bit of experience can override the hashes already without much trouble, before and after this pr. But this should help new nix users who can use `nix-env` but have not learned the Nix language yet. The intention is that as new compiler versions appear, they are added to the list instead of replacing the former ones, except with patch version updates.
