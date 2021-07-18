From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bisq-desktop: Nix package improvements
Date: Sun, 18 Jul 2021 11:46:47 +0000
Message-ID: <130511.rc671829819@nixpkgs.nixlore.dev>
In-Reply-To: <130511.patch.1405110f5692@nixpkgs.nixlore.dev>
References: <130511@nixpkgs.nixlore.dev> <130511.patch.1405110f5692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130511#discussion_r671829819
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bisq-desktop/default.nix b/pkgs/applications/blockchains/bisq-desktop/default.nix
> @@ -8,47 +8,27 @@
> [...]
> 
> -    # Setup a temporary Tor instance
> -    TMPDIR=$(${coreutils}/bin/mktemp -d)
> -    CONTROLPORT=$(${coreutils}/bin/shuf -i 9100-9499 -n 1)
> -    SOCKSPORT=$(${coreutils}/bin/shuf -i 9500-9999 -n 1)
> -    ${coreutils}/bin/head -c 1024 < /dev/urandom > $TMPDIR/cookie
> +    # This is just a comment to convince Nix that Tor is a
> +    # runtime dependency; The Tor binary is in a *.jar file.

```suggestion
    # runtime dependency; The Tor binary is in a *.jar file,
    # whereas Nix only scans for hashes in uncompressed text.
```
