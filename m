From: "kamentomov" <kamentomov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] implement fscrypt for PAM
Date: Thu, 11 Feb 2021 14:30:52 +0000
Message-ID: <101604.c777501377@nixpkgs.nixlore.dev>
In-Reply-To: <101604@nixpkgs.nixlore.dev>
References: <101604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101604#issuecomment-777501377
X-GitHub-Login: kamentomov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos Thanks for commenting. This looked so dead.

> @kamentomov “Allow edits from maintainers.” won't work for you because you need commit access to Nixpkgs. I'd probably be better to suggest changes via the GH UI or link to your commit / post a patch so that @NeoTheFox could cherry-pick/apply it.

I pushed to @NeoTheFox's repo and that worked. @NeoTheFox  thanks for graning me access.

> But in any case I'm not sure if this PR can get merged anytime soon (I'd recommend to find/ping some more appropriate reviewers).

Could you please help us with this? I don't know who is qualified to review this.

> The thing's I'm a bit concerned about:
> 
> * `fscrypt-experimental` is named that way because there isn't a stable release yet: https://github.com/google/fscrypt#note-about-stability

Stragely the package is not experimental in other OSes. Nevertheless, `experimental` in the name seems good enough for me. I mean I don't think we shall do something additional except keeping the name as it is until they reach a non-experimental version. Please tell us if you have any furhter concerns?

> * There are different options to enable the PAM module and they have different trade-offs: https://github.com/google/fscrypt#enabling-the-pam-module-on-other-linux-distros

The currently used approach to enable `fscrypt` seems OK to me. It fits with the rest in `pam.nix`.
 
>   * I.e. we'd need to decide what's the best default for Nixpkgs.
> * I'm not sure if this belongs to `nixos/modules/security/pam.nix` (there's already a comment that "Most of these should be moved to specific modules.")

Moving to specific modules is a larger task so shouldn't we fit to the current approach until there is a volunteer to do a refactoring?
