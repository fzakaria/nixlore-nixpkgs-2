From: "Aehmlo" <Aehmlo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deldir: specify iconv library for darwin.
Date: Fri, 21 Oct 2022 14:21:46 +0000
Message-ID: <196979.c1287036559@nixpkgs.nixlore.dev>
In-Reply-To: <196979@nixpkgs.nixlore.dev>
References: <196979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196979#issuecomment-1287036559
X-GitHub-Login: Aehmlo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does look like this fixes `deldir`. There's another iconv-related issue that arises when trying to install `interp` (the package I'm really after), but `nix-shell -E 'with import ./default.nix {}; runCommand "dummy" { buildInputs = [ rPackages.deldir ]; } ""'` works without issue for me on aarch64-darwin.

Update: the new build failure seems to be with `interp` itself, and adding `interp = lib.optionals stdenv.isDarwin [ pkgs.libiconv ];` to `packagesWithBuildInputs` on top of this patch makes the whole thing work for me on aarch64-darwin.
