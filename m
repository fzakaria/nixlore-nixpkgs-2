From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `yaml-to-dhall` is not included in `dhall-json`
Date: Mon, 31 Jan 2022 03:33:30 +0000
Message-ID: <157325.c1025346953@nixpkgs.nixlore.dev>
In-Reply-To: <157325@nixpkgs.nixlore.dev>
References: <157325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157325#issuecomment-1025346953
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `haskellPackages.dhall-yaml`

What's happening here is that some Haskell packages provide top-level attributes where `pkgs.${foo} = pkgs.haskell.lib.justStaticExecutables pkgs.haskellPackages.${foo}`.  For example, that's the case for `dhall-json`, but nobody has wrapped `dhall-yaml` in a similar way, yet
