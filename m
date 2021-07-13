From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: use sha256
Date: Tue, 13 Jul 2021 16:22:15 +0000
Message-ID: <130097.rc668921567@nixpkgs.nixlore.dev>
In-Reply-To: <130097.rc668900162@nixpkgs.nixlore.dev>
References: <130097@nixpkgs.nixlore.dev> <130097.rc668900162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130097#discussion_r668921567
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/fixHashes.awk b/pkgs/tools/typesetting/tex/texlive/fixHashes.awk
> @@ -10,7 +10,7 @@ BEGIN {
>      print "No match for \""$0"\"" > "/dev/stderr"
>      exit 1
>    }
> -  cmd="nix-hash --type sha1 --base32 "$0
> +  cmd="nix-hash --type sha256 --base32 "$0

Yes, but this is not used by users, only by maintainers. There are many sri hashes in nixpkgs already, and the big chunk of those must have come from the use of nix command.
