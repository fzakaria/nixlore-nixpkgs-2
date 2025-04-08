From: "Korny666" <Korny666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: smartgithg
Date: Tue, 08 Apr 2025 06:16:40 +0000
Message-ID: <225278.c2785344063@nixpkgs.nixlore.dev>
In-Reply-To: <225278@nixpkgs.nixlore.dev>
References: <225278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225278#issuecomment-2785344063
X-GitHub-Login: Korny666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you. So there is no permanent link to the tar archive of a version possible, right?

No - i got my own definition as a workaround so i can build it any time

```
{ smartgithg, fetchurl, lib }:
smartgithg.overrideAttrs (old: rec {
  version = "24.1.3";

  src = fetchurl {
    url = "https://www.syntevo.com/downloads/smartgit/smartgit-linux-${builtins.replaceStrings [ "." ] [ "_" ] version}.tar.gz";
    sha256 = "sha256-YhgE1Y0L8lzefJnvswKwIFnx6XIo40DszAr/cxOoOds=";
  };
  meta.licence = lib.licenses.free;
})
```

keep in mind to change the sha256 if you change the version ;)
