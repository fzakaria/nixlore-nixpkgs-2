From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Minimise accidental users of `minimal-bootstrap` package set
Date: Mon, 24 Jul 2023 05:42:04 +0000
Message-ID: <244966.c1647243380@nixpkgs.nixlore.dev>
In-Reply-To: <244966@nixpkgs.nixlore.dev>
References: <244966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244966#issuecomment-1647243380
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I liked the original title better; Nix has a culture-specific redefinition of what "RFC" means, and an entire baroque process for doing them).

> Another potential minor annoyance might be vulnerability scanning tools detecting the use of old package versions deep down in the stdenv bootstrap and triggering a false-positive. [Example (repology)](https://repology.org/projects/?search=&maintainer=&category=minimal-bootstrap&inrepo=nix_unstable&notinrepo=&repos=&families=&repos_newest=&families_newest=&vulnerable=on)

Honestly this sounds like a problem with Repology, not Nixpkgs.

> Trying to use these packages in the real world will currently most likely fail, warning you that the only supported platform is `i686-linux`

Easy solution: don't expose it as a top-level entry in `all-packages.nix`.  Make it private to `pkgs/stdenv` (which is where we should consider moving it once we are ready to make the switch).
