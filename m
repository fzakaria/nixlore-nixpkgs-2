From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: GPU-enabled tests
Date: Thu, 25 May 2023 06:24:48 +0000
Message-ID: <225912.c1562347597@nixpkgs.nixlore.dev>
In-Reply-To: <225912@nixpkgs.nixlore.dev>
References: <225912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1562347597
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe even get a special branch into Nix itself so that it would expose these paths conditionally depending on whether a derivation asks for the "feature"

You can actually do that using the [pre-build-hook](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conhttps://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-pre-build-hookf-pre-build-hook) feature. I haven't used it myself so take that with a grain of salt, but I suspect that something like the one below would work:

```sh
#!/bin/sh

DRV="$1"

# Do we have the "expose-cuda" required feature?
if nix derivation show "$DRV" | jq --exit-status '.["'"$DRV"'"].env.requiredSystemFeatures | contains("expose-cuda")'; then
  echo "extra-sandbox-paths"
  echo "/run/opengl-driver/lib=/run/opengl-driver/lib"
  echo "/dev=/dev"
fi
```
