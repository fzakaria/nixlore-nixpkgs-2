From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: disable tests if cross
Date: Thu, 06 Apr 2023 03:22:05 +0000
Message-ID: <224903.c1498438433@nixpkgs.nixlore.dev>
In-Reply-To: <224903@nixpkgs.nixlore.dev>
References: <224903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224903#issuecomment-1498438433
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this changes nothing for native builds, but at least builds for aarch64 on x86-64 (tested with #224901), I'm not opposed to merging this, but I'd strongly prefer fixing the stuff that does not work over disabling it:

- the manpages build when we use `buildPackages.python3Packages.sphinx` instead of `python3.pkgs.sphinx` and move `check` to `buildInputs`.
- synctex support works when texlive.bin cross-compiles, so I'd love to get #223303 in instead (yes, I know that this is terrible to review)
