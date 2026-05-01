From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: display progress bar
Date: Fri, 01 May 2026 04:22:10 +0000
Message-ID: <210663.c4357787668@nixpkgs.nixlore.dev>
In-Reply-To: <210663@nixpkgs.nixlore.dev>
References: <210663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210663#issuecomment-4357787668
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would support a set of "nix command substitution" options for `nixos-rebuild-ng`, allowing you to specify your own binaries (usually wrappers) for `nix`, `nix-build`, etc. That way it's not specific to nom, and can be used for a variety of purposes, not just output modification.

EDIT: Hmm... nixos-rebuild does use the new nix binaries when building, normally... so wrappers would disable that. Maybe you supply a "prefix wrapper"? So `nixos-rebuild-ng` calls `your_wrapper /nix/store/hash-nix-whatever/bin/nix build <whatever>` or `your_wrapper /nix/store/hash-nix-whatever/bin/nix-build <whatever>`? The wrapper could then look at the basename of arg1 if necessary and behave differently, but it still allows nixos-rebuild to choose the nix binary in use.
