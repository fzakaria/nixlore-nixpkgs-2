From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.Rserve does not install library Rserve and cli tools does not start
Date: Sat, 25 Nov 2023 21:10:54 +0000
Message-ID: <213007.c1826420708@nixpkgs.nixlore.dev>
In-Reply-To: <213007@nixpkgs.nixlore.dev>
References: <213007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213007#issuecomment-1826420708
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'd also need to also add `R` to the used packages, because `R` contains the setup-hook, which discovers R packages
command: `nix-shell -p R rPackages.Rserve`

This is not specific to `Rserve`

Instead of using `nix-shell -p`, I'd recommend using an environment with `mkShell` (or alternatives), and using either `nix-shell` or `nix develop`
