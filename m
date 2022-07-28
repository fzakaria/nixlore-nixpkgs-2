From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-server: 1.8-988 -> 1.8-1021
Date: Thu, 28 Jul 2022 03:44:32 +0000
Message-ID: <183113.c1197621041@nixpkgs.nixlore.dev>
In-Reply-To: <183113@nixpkgs.nixlore.dev>
References: <183113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183113#issuecomment-1197621041
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean?

```nix
let
  urlVersion = builtins.replaceStrings [ "." "-" ] [ "00" "0" ];
in
stdenv.mkDerivation (finalAttrs: {
  pname = "roon-server";
  version = "1.8-1021";

  src = fetchurl {
    url = "https://download.roonlabs.com/builds/RoonServer_linuxx64_${urlVersion finalAttrs.version}.tar.bz2";
    hash = "sha256-obG6e/6AxNvUZkZzgS2QAxoSbJIM2pwuQDI0O2B90J8=";
  };

  # ...
})
```

This would work very nicely for overriding the version if we had a nice way of overriding just the output hash for fetchers. Definitely something to consider if/once we get that, though.
