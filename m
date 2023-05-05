From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Fri, 05 May 2023 15:55:23 +0000
Message-ID: <230131.c1536457540@nixpkgs.nixlore.dev>
In-Reply-To: <230131@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#issuecomment-1536457540
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat related: I have played with cross compiling `scipy` by forking it and adding a `flake.nix` to it. I also discussed my progress with upstream [here](https://github.com/scipy/scipy/issues/14812#issuecomment-1442031341). I also experienced the need to completely override the `buildPhase`, here's a link to my fork:

[scipy/scipy@`main...doronbehar:scipy:nixFlake.deb`#diff-0c96cbb3b4](https://github.com/scipy/scipy/compare/main...doronbehar:scipy:nixFlake.deb#diff-0c96cbb3b4110e12ea05b55f320dc4b31e769e118ba3c6c7828344d988b4bd39)

I haven't contributed the changes to Nixpkgs yet, because the stable scipy version is still missing some patches that will make this work, not to mention issues in `meson-python`. Anyway, it'd be nice if the patch here will also include such a `cross-file.txt` - that will essentially make sure scipy is "always cross compiled".

Ideally, every package that depends on `meson-python`, would be built with a `cross-file.txt` such as this, hence I think this should be the naming of the `format` attribute you use here... I think currently only scipy depends on `meson-python` directly.
