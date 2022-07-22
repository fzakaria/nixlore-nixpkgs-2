From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psipred: init at 4.0
Date: Fri, 22 Jul 2022 02:42:24 +0000
Message-ID: <182336.rc927242272@nixpkgs.nixlore.dev>
In-Reply-To: <182336.rc927131507@nixpkgs.nixlore.dev>
References: <182336@nixpkgs.nixlore.dev> <182336.rc927131507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182336#discussion_r927242272
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/psipred/default.nix b/pkgs/applications/science/biology/psipred/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchFromGitHub, blast, tcsh, dbPath ? "uniref90.fasta", }:

Since it is a tcsh script, maybe it can be patched with an environment variable, that makes it simpler to switch databases. Actually, upstream should do that.

But it should have as default value `uniref90.fasta`, and I am not sure about how to set a default value for the variable in tcsh if it is not defined, like in bash.
