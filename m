From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/steam: Add fonts to /usr/share/fonts in the FHS
Date: Sun, 12 Feb 2023 15:38:20 +0000
Message-ID: <195521.c1427062982@nixpkgs.nixlore.dev>
In-Reply-To: <195521@nixpkgs.nixlore.dev>
References: <195521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195521#issuecomment-1427062982
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll be honest. I lack the social spoons to deal with further going back and forth on this PR. If someone else wants to take the work done so far, and make it acceptable, I'm more than welcome to let them.

The issue is, as I understand it, that some unity games (At the very least, the one that lead me to making this PR, Kerbal Space Program) don't use fontconfig or any other native linux function for looking up fonts. I decuded this because KSP was doing an opendir syscall to `/usr/share/fonts`, and fonts were missing when in-game. The solution for this for me was to make `/usr/share/fonts` exist inside the FHS, by way of a [patch to my local nixos flake](https://git.camnet.site/homelab/nixos/commit/2dd8f189685ef22ba9bbdae9b477d4da80316e6b) which made the relevent files exist inside the FHS, this resulted in fonts being rendered in-game, at least after adding them to my flake's relevent file, but is highly specific to my current flake setup, so I tried to generalise it for this PR.
