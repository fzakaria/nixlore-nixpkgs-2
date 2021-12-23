From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Thu, 23 Dec 2021 11:09:22 +0000
Message-ID: <93883.c1000228269@nixpkgs.nixlore.dev>
In-Reply-To: <93883@nixpkgs.nixlore.dev>
References: <93883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883#issuecomment-1000228269
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue would already be occurring with many packages appearing both on CRAN and in BioC.

It's part of BioC naming policy to avoid naming collisions with CRAN so this should be very infrequent (from https://www.bioconductor.org/developers/package-submission/):

> Packages should be named in a way that does not conflict (irrespective of case) with any current or past BIOCONDUCTOR package, nor any current CRAN package.

Currently there is one package (interacCircos) that is both in CRAN and BioC, and it probably should be reported upstream to resolve the issue.

> I think it is probably preferable to append the git packages to the rPackages tree, perhaps with a e.g. `.gitPackages` subtree. Nice to keep everything in one place in my opinion. Its tough to know at this moment the scale of non CRAN non BioC packages that people would want though, if it's 5 then maybe a nix file per package is fine, but if there are hundreds maybe not. What do you think?

Even if it's hundreds I don't think it will be an issue, after all most of nixpkgs is handled this way. I still feel like generate-r-packages is the wrong machinery for updating github hosted packages and that other existing tooling (`nix-update`) is more suitable. This also already handles non-github hosted repositories (at least gitlab).

I also agree with you and think it's useful to have them in grouped in a subtree not top-level, maybe in another top-level tree called `rPackagesExtra` so there's a clear distinction between the CRAN/BioC repositories and packages hosted elsewhere. I'm not keen on a subtree of rPackages as we may end up with a conflict if a CRAN/BioC package with the same name appears.
