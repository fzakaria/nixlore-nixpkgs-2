From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcWithPackages: throw on old override interface
Date: Thu, 27 Jan 2022 17:24:19 +0000
Message-ID: <156971.c1023465417@nixpkgs.nixlore.dev>
In-Reply-To: <156971@nixpkgs.nixlore.dev>
References: <156971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156971#issuecomment-1023465417
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the error message as expected.

Looking across nixpkgs, I couldn't find a consistent pattern. `useX` and `withX` are both used widely for boolean flags. With is more common, 2971 vs 1362 (rough estimate with `git grep ' use[A-Z]' | wc -l`).

The main thing I'll point out is that there's `withHoogle` too. It's really inconsistent to have one `with` and the other `use`. IMO the GHC nix file should be changed instead to use `withLLVM`.
