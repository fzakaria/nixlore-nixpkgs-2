From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request - Kopia
Date: Sat, 01 Feb 2025 20:53:32 +0000
Message-ID: <163024.c2629109426@nixpkgs.nixlore.dev>
In-Reply-To: <163024@nixpkgs.nixlore.dev>
References: <163024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163024#issuecomment-2629109426
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ppenguin regarding the first question, I assume it's related to this: https://github.com/kopia/kopia/issues/4208

TL;DR: Doing a BTRFS/ZFS/etc. snapshot, then running kopia snapshot on that to avoid torn reads.

Thinking about it, I believe this may actually be best done via a PR to kopia itself, though having a nix-packaged wrapper wouldn't be so bad IMO.

@tecosaur Looks good! I'm personally not sure whether specifying `kopiaPolicyType` fully is the right way to go; wouldn't that require the module to stay in lock-step with new options added to kopia upstream?
