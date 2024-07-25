From: "NireBryce" <NireBryce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add postResumeCommands option
Date: Thu, 25 Jul 2024 18:17:23 +0000
Message-ID: <240651.c2251130033@nixpkgs.nixlore.dev>
In-Reply-To: <240651@nixpkgs.nixlore.dev>
References: <240651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240651#issuecomment-2251130033
X-GitHub-Login: NireBryce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels badly named, or it's supposed to be in the conditional block above it, since as far as I can tell this will execute regardless of hibernate, but it's described in stage-1.nix as only triggering after resume, not regardless of resume.  (there's also the possibility that boot counts as resume, but maybe it needs to be more clear?)

I can't easily find any descriptions outside this PR, which I only found searching the nixOS discourse today for where I found postResumeCommands from.

but muddling through stage-1-init.sh it seems like this triggers regardless, which seems like it'd also cause issues with hibernate, but my Linux sleep states knowledge is very, very rusty.
