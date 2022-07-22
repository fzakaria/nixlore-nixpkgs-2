From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psipred: init at 4.0
Date: Fri, 22 Jul 2022 02:19:34 +0000
Message-ID: <182336.rc927234234@nixpkgs.nixlore.dev>
In-Reply-To: <182336.rc927131507@nixpkgs.nixlore.dev>
References: <182336@nixpkgs.nixlore.dev> <182336.rc927131507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182336#discussion_r927234234
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/psipred/default.nix b/pkgs/applications/science/biology/psipred/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchFromGitHub, blast, tcsh, dbPath ? "uniref90.fasta", }:

`DB` is an external amino acid sequence database, used by psipred.
This database may already prepare on the shared machine, and the path depends on its environment.
Since `dbPath` is [hard-coded](https://github.com/psipred/psipred/blob/5f68ee34f4b23daae6d1fea0b7a450ba40871e8b/BLAST%2B/runpsipredplus#L14) in `runpsipredplus` which is an executable script, you need to specify `dbPath` in a patch.
For example, `/shared/database/uniref90`, `/foo/bar/uniclust50` or  `${uniref90}/data/uniref90` if you make a derivation for uniref90.

Therefore, you should override the `dbPath` for your specific machine environment to use this package.
