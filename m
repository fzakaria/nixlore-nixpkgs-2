From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: use b2 from boost-build for building
Date: Wed, 04 Aug 2021 12:49:25 +0000
Message-ID: <132597.c892629674@nixpkgs.nixlore.dev>
In-Reply-To: <132597@nixpkgs.nixlore.dev>
References: <132597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132597#issuecomment-892629674
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build nix

Fixed the issue on darwin now, `nix` builds now which was previously failing with unresolved symbols in `checkPhase`. This was because boost's build doesn't actually set an `rpath` for the libraries it produces, so `dyld` can't resolve the references to `@rpath` when the boost libs load each other.
