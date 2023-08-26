From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Sat, 26 Aug 2023 19:09:04 +0000
Message-ID: <127902.c1694483771@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1694483771
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nathanscully I have confirmed that the same crash is present with the current 29.1 derivation, but am looking to test against https://github.com/NixOS/nixpkgs/pull/241692 and potentially https://github.com/NixOS/nixpkgs/pull/229210 when I can.

I am skeptical of the above patch; there's nothing nix-specific about it and given the extent to which apple freely contributes patches in llvm upstream (per git log grep, 5307 commits with apple email addresses since 2020), I don't think it would make sense that they've been internally maintaining a patch for fixes to core objective-c language features like autorelease. More likely IMO is that some component in the dependency chain of this package is omitting a barrier that goes unnoticed under other platforms because of how weakly-ordered armv8a is, and we're just using a super old toolchain here. See https://gcc.gnu.org/bugzilla/show_bug.cgi?id=65697 for an example.

As for testing, you can just clone nixpkgs, hack on `pkgs/applications/editors/emacs/generic.nix`, then run `nix-build -A emacs29-macport` to build it and run it directly from `./result`.
