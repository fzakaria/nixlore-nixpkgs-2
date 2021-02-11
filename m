From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] implement fscrypt for PAM
Date: Thu, 11 Feb 2021 13:48:02 +0000
Message-ID: <101604.c777469894@nixpkgs.nixlore.dev>
In-Reply-To: <101604@nixpkgs.nixlore.dev>
References: <101604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101604#issuecomment-777469894
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I continue not to have rights.

@kamentomov “Allow edits from maintainers.” won't work for you because you need commit access to Nixpkgs. I'd probably be better to suggest changes via the GH UI or link to your commit / post a patch so that @NeoTheFox could cherry-pick/apply it.

But in any case I'm not sure if this PR can get merged anytime soon (I'd recommend to find/ping some more appropriate reviewers).
The thing's I'm a bit concerned about:
- `fscrypt-experimental` is named that way because there isn't a stable release yet: https://github.com/google/fscrypt#note-about-stability
- There are different options to enable the PAM module and they have different trade-offs: https://github.com/google/fscrypt#enabling-the-pam-module-on-other-linux-distros
  - I.e. we'd need to decide what's the best default for Nixpkgs.
- I'm not sure if this belongs to `nixos/modules/security/pam.nix` (there's already a comment that "Most of these should be moved to specific modules.")
