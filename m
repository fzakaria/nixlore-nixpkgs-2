From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 21:05:10 +0000
Message-ID: <176464.rc892866796@nixpkgs.nixlore.dev>
In-Reply-To: <176464.patch.163ffce31d78@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.patch.163ffce31d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r892866796
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/prelink/default.nix b/pkgs/development/tools/misc/prelink/default.nix
> @@ -1,22 +1,46 @@
> [...]
> -  src = fetchurl {
> -    url = "https://people.redhat.com/jakub/prelink/prelink-${version}.tar.bz2";
> -    sha256 = "1w20f6ilqrz8ca51qhrn1n13h7q1r34k09g33d6l2vwvbrhcffb3";
> -  };
> +  # PASS 36 FAIL 10
> +  # ld: cannot find reloc2lib2.so: No such file or directory
> +  # cp: cannot create regular file 'deps1.tree/lib/libstdc++.so.6.0.29.orig': Permission denied
> +  doCheck = false;

Remove some testcases so we at least have some coverage?
