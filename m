From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/spacenavd: run as user service
Date: Mon, 12 Apr 2021 22:22:55 +0000
Message-ID: <118617.c818281816@nixpkgs.nixlore.dev>
In-Reply-To: <118617@nixpkgs.nixlore.dev>
References: <118617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118617#issuecomment-818281816
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> I could of course also patch spnavcfg accordingly. What do you think?

> If we're already patching spacenavd and co., then I think we should really do this. I don't have a strong opinion about whether the daemon should be a user service or not, but I'd really like to run spnavcfg without sudo.

Yeah, then let's also add the same config file location logic to spnavcfg, so it can read and edit user config. We certainly don't want to setuid spnavcfg and have it poke around in `/etc`.
