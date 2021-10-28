From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable SEEK_HOLE in coreutils 9.0
Date: Thu, 28 Oct 2021 08:54:57 +0000
Message-ID: <143208.c953645686@nixpkgs.nixlore.dev>
In-Reply-To: <143208@nixpkgs.nixlore.dev>
References: <143208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143208#issuecomment-953645686
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eggert One thing that I just remembered tonight is the Nix substitution mechanism which may be causing some of the non-ZFS issues. When building something locally (no matter the filesystem), Nix tries to query the builds results from the cache.nixos.org (where the builders are at least partially ZFS-backed iirc).
This means that even when somebody is building locally on ext4, they may get substituions for intermediate build products (like the Go compiler) that were built on ZFS.

The problem is that it's really hard to tell what happened here since paths that are substituted and paths that are built locally cannot really be told from each other and disabling substitution entirely means huge local rebuilds.
