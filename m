From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Separate static libraries to dev outputs automatically
Date: Thu, 02 Jun 2022 14:14:42 +0000
Message-ID: <164141.c1144917523@nixpkgs.nixlore.dev>
In-Reply-To: <164141@nixpkgs.nixlore.dev>
References: <164141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164141#issuecomment-1144917523
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Haskell (GHC) libraries can be linked into binaries either dynamically or statically, as desired, it’s just that nearly every library or compiler change amounts to an ABI incompatibility, so the traditional (outside of Nix) benefit of transparent upgrades does not apply, only that of sharing read-only pages. I don’t know which way Nix links by default. (Glibc is always linked dynamically.) Of course, the `.a` files are as large and as useless at runtime as for any other language that uses them.
