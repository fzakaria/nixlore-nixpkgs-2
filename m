From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 22 Oct 2021 01:11:12 +0000
Message-ID: <93659.c949151295@nixpkgs.nixlore.dev>
In-Reply-To: <93659@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#issuecomment-949151295
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I forgot I had rebased a bit so Github's [force-pushed link](https://github.com/NixOS/nixpkgs/compare/797680ac249e53938e2d6cbcefdae3535b88c075..881a0aecbfdff77278f1b3d511ea475eef5afbb4) is not pretty; the diff is b3dc3af437f..58410e3735e, changelog is:
- [X] Support relative paths in `security.gnupg.agent.keyring.${keygrip}.passwordGpg`, like "gnupg/root.gpg". I am keeping the default to "keygrip/${keygrip}.gpg", but I know it's a bit catch22 when the key is created from an encrypted password which can't obviously already have the keygrip in it's path.
- [X] Add `"-o" "StrictHostKeyChecking=yes"` to the default `security.gnupg.agent.keyring.${keygrip}.ssh`, to better ensure secrets are not sent where they should not.
- [X] Use `lib.mapNullable`.
- [X] Fix typo in tracing comment.
