From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psipred: init at 4.0
Date: Sat, 23 Jul 2022 08:57:33 +0000
Message-ID: <182336.rc928099248@nixpkgs.nixlore.dev>
In-Reply-To: <182336.rc927131507@nixpkgs.nixlore.dev>
References: <182336@nixpkgs.nixlore.dev> <182336.rc927131507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182336#discussion_r928099248
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/psipred/default.nix b/pkgs/applications/science/biology/psipred/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchFromGitHub, blast, tcsh, dbPath ? "uniref90.fasta", }:

The usual for environment variables is to be uppercase, so it would be better to set it to  DB_PATH, but even that sounds too generic. Looks like BLAST_DATA or BLAST_DATA_BANK are the better choice, given the comment.
