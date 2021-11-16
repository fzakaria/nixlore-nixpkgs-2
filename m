From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Tue, 16 Nov 2021 13:44:49 +0000
Message-ID: <143820.c970288628@nixpkgs.nixlore.dev>
In-Reply-To: <143820@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#issuecomment-970288628
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a patch for GHC adding jobserver support: https://gitlab.haskell.org/ghc/ghc/-/merge_requests/7000. Hopefully I can get some encouraging performance numbers with nix soon.

> I am not sure I am for this patch. This has the potential to introduce many subtle reproducibility issues, not to mention it's not very pure. Since we're so close, an approach that utilises Nix as explained in RFC 92 is much better IMO.

We allow NIX_BUILD_CORES in, and that probably has similar scope for reproducibility issues, right?

@pennae's patch is very much opt in, if the user isn't running a job-server then it's do-nothing. It also has to be enabled explicitly for any tool, which can hopefully be verified to not behave improperly.
