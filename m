From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package auctex fails to be fetched
Date: Thu, 11 Feb 2021 17:55:58 +0000
Message-ID: <110796.c777677962@nixpkgs.nixlore.dev>
In-Reply-To: <110796@nixpkgs.nixlore.dev>
References: <110796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110796#issuecomment-777677962
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This nix function adds the archive link to an ELPA package:

```nix
lzip:
# ELPA keeps old versions only lzip-compressed.
# The current version is only available uncompressed.
# So we add the archive link to the packages.
pkg: pkg.overrideAttrs (old: {
  src = old.src.overrideAttrs (sold: {
    # The compressed archive appends a '.lz' to the url.
    # We try the archive url first, since a package is probably
    # current for a short time.
    urls = builtins.concatMap (url: ["${url}.lz" url]) sold.urls;
    downloadToTemp = true;
    postFetch = ''
      ${lzip}/bin/lzip -d $downloadedFile -c > $out || cp $downloadedFile $out
    '';
  });
})
```

The question is: Where should this go? @ttuegel @adisbladis 

1. The definition of `buildElpa`?
2. An extra fetcher `fetchElpa`?
3. Shall [emacs2nix](https:/ttuegel/emacs2nix) generate modified fetchurl args directly?
4. Anything better?

**Edit:**

An alternative could theoretically be to not use the elpa archive but add archive.org links, as for the printer drivers. This way, the archive tars don't need to be decompressed, removing the `lzip` dependency.
