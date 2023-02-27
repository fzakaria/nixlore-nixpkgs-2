From: "nikamarisa" <nikamarisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: 1.6 -> 2022-05-26
Date: Mon, 27 Feb 2023 10:37:11 +0000
Message-ID: <217345.rc1118561754@nixpkgs.nixlore.dev>
In-Reply-To: <217345.rc1113260538@nixpkgs.nixlore.dev>
References: <217345@nixpkgs.nixlore.dev> <217345.rc1113260538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217345#discussion_r1118561754
X-GitHub-Login: nikamarisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -8,12 +8,12 @@
> [...]
> -  version = "1.6";
> +  version = "2022-05-26";
>  
>    # Note: do not use fetchpatch or fetchFromGitHub to keep this package available in __bootPackages
> -  src = fetchurl {
> -    url = "https://github.com/stedolan/jq/releases/download/jq-${version}/jq-${version}.tar.gz";
> -    sha256 = "sha256-XejI4pqqP7nMa0e7JymfJxNU67clFOOsytx9OLW7qnI=";
> +  src = builtins.fetchTarball {

How about manually doing what `fetchzip` does? It avoids depending on `unzip` but should avoid the issue um unstable archive hashes.

```suggestion
  src = fetchurl {
    url = "https://github.com/stedolan/jq/archive/cff5336ec71b6fee396a95bb0e4bea365e0cd1e8.tar.gz";
    sha256 = "sha256-gsngye7EAmdSqH7ZH1g8/sQFj1nJWEGHpt48T8qXjZ0=";

    recursiveHash = true;
    downloadToTemp = true;

    postFetch = ''
      unpackDir="$TMPDIR/unpack"
      mkdir "$unpackDir"
      cd "$unpackDir"
      renamed="$TMPDIR/jq.tar.gz"
      mv "$downloadedFile" "$renamed"
      tar -xf "$renamed"
      chmod -R +w "$unpackDir"
      fn=$(cd "$unpackDir" && ls -A)
      mv "$unpackDir/$fn" "$out"
      chmod 755 "$out"
    '';
  };
```
