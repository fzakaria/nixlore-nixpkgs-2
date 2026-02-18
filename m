From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Wed, 18 Feb 2026 13:44:02 +0000
Message-ID: <259641.c3920912242@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-3920912242
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to backport the new cosmic releases to 25.11?

I'm sorry, it doesn't look like anyone is free enough to work on it. Not just backport but also maintain the backports. If anyone is motivated, please feel free to pick it up.

Part of responsibilities are basically:
1. Backport the commits. Doesn't matter if you don't backport. You can create your own commits. They're simple version bumps.
2. Test your commits. I run the `nixosTests` that we have. It _should_ cover almost everything "devastating" (broken compositor and other crucial things in the stack). I run `nixpkgs-review pr --print-result --eval local --build-graph nix --additional-package nixosTests.cosmic --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic-autologin-noxwayland --additional-package nixosTests.cosmic-noxwayland <PR_ID>` on the PRs. Additionally, I build an ISO and test out basic functionality.
3. Be ready to fix any breakage caused either by the COSMIC commits or by related packages like the rust build infrastructure in nixpkgs, etc.
