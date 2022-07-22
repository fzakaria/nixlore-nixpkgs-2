From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psipred: init at 4.0
Date: Fri, 22 Jul 2022 05:54:48 +0000
Message-ID: <182336.rc927313608@nixpkgs.nixlore.dev>
In-Reply-To: <182336.rc927131507@nixpkgs.nixlore.dev>
References: <182336@nixpkgs.nixlore.dev> <182336.rc927131507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182336#discussion_r927313608
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/psipred/default.nix b/pkgs/applications/science/biology/psipred/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchFromGitHub, blast, tcsh, dbPath ? "uniref90.fasta", }:

The default value is not important.
> The default is to assume that the program is installed in the current directory - this is probably NOT what you want!
https://github.com/psipred/psipred/blob/5f68ee34f4b23daae6d1fea0b7a450ba40871e8b/README#L43

Is it appropriate to remove `dbPath` from the input and replace the variable ${dbPath} with the environment variable $dbpath as follows?

```diff
- { lib, stdenv, fetchFromGitHub, blast, tcsh, dbPath ? "uniref90.fasta", }:
+ { lib, stdenv, fetchFromGitHub, blast, tcsh, }:
```

```diff
- postPatch = ''
-     substituteInPlace ./BLAST+/runpsipredplus \
-       --replace "uniref90filt" "${dbPath}" \
+ postPatch = ''
+     substituteInPlace ./BLAST+/runpsipredplus \
+       --replace "uniref90filt" '"$dbpath"'  \
```
