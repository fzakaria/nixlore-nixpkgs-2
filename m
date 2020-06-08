From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pygments: 2.5.2 -> 2.6.1
Date: Mon, 08 Jun 2020 23:51:36 +0000
Message-ID: <89845.c640946598@nixpkgs.nixlore.dev>
In-Reply-To: <89845@nixpkgs.nixlore.dev>
References: <89845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89845#issuecomment-640946598
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure something major is being touched by this.

```
[0/30670 built, 64/24244/28058 copied (160509.0/183327.7 MiB), 79361.0/92867.2 MiB DL] fetching source from https://cache.nixos.org
```

 A wild guess would be that it's `asciidoc` and it's touching the whole documentation.

```nix
all-packages.nix
--
2314-  asciidoc-full = appendToName "full" (asciidoc.override {
2315:    inherit (python2Packages) pygments;
2316-    texlive = texlive.combine { inherit (texlive) scheme-minimal dvipng; };
2317-    enableStandardFeatures = true;
2318-  });
--
2320-  asciidoc-full-with-plugins = appendToName "full-with-plugins" (asciidoc.override {
2321:    inherit (python2Packages) pygments;
2322-    texlive = texlive.combine { inherit (texlive) scheme-minimal dvipng; };
2323-    enableStandardFeatures = true;
2324-    enableExtraPlugins = true;
```
