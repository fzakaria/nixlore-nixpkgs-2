From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Adding MKL support
Date: Tue, 17 Jan 2023 03:38:16 +0000
Message-ID: <210977.c1384792996@nixpkgs.nixlore.dev>
In-Reply-To: <210977@nixpkgs.nixlore.dev>
References: <210977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210977#issuecomment-1384792996
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The BLAS abstraction builds a shared object by copying one of the providers, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/alternatives/blas/default.nix. If you check your libblas above (with e.g., `nix show-derivation /nix/store/f7bj3ac2bysmkgd7amnczz8gnpjavigz-blas-3/lib/libblas.so.3`) you should find it is build by copying MKL.
