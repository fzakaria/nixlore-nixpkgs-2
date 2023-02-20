From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ioquake3: fix binaries installation location; bump version
Date: Mon, 20 Feb 2023 21:39:20 +0000
Message-ID: <209008.c1437579265@nixpkgs.nixlore.dev>
In-Reply-To: <209008@nixpkgs.nixlore.dev>
References: <209008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209008#issuecomment-1437579265
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it broke `quake3wrapper`-based installs like `quake3demo`. Do you want to give it a try and see if it needs a fix?

Reproducer:

```
$ NIXPKGS_ALLOW_UNFREE=1 nix build -f. quake3demo -L
...
quake3-demo> Builder called die: Cannot wrap '/nix/store/khlq2wa0i7rab4vkzvk4pl54lyi6c36d-quake3-demo-1.11-6-ioquake3-unstable-2022-11-24/bin/quake3' because it is not an executable file
```
