From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Sun, 03 May 2026 19:36:36 +0000
Message-ID: <205690.c4366992269@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4366992269
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not strongly opposed, but 

* Grepping for `passAsFile` on nixpkgs master yields only 91 hits, and some more removals are on their way from staging, so it's almost getting extinct.
* I don't have exact numbers at hand, but in a significant number of my recent PRs I could actually avoid an intermediate file by - yes - using `printf "%s" "$var"` but piping directly into a command instead of having it read from the `$varPath`-file. This seems like a small improvement that would not be covered with a hook? Or, in some cases, reading from the `$NIX_ATTRS_JSON_FILE` file directly.
* I personally don't find support for both `__structuredAttrs = true/false` very compelling for most derivations, especially now that nixpkgs-vet doesn't allow `__structuredAttrs = false;` anymore for new packages. I can see the argument for allowing both modes for more library-like functions, but there I would value the clarity of a direct `printf` over a layer of indirection via a hook.

In short, I would not write it myself, but if people like it I'll agree to disagree :)
