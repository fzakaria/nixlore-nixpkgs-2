From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: ignore redundant fallbackToPassword (systemd-initrd)
Date: Sat, 04 Nov 2023 23:37:31 +0000
Message-ID: <195758.c1793581417@nixpkgs.nixlore.dev>
In-Reply-To: <195758@nixpkgs.nixlore.dev>
References: <195758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195758#issuecomment-1793581417
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only other idea I have is allowing `fallbackToPassword` to be `nullOr bool` type and then use `if/else` to set it to false or null depending on if initrd.system.enable is true.

But at this point, I'm thinking I might abandon this, since it should be taken care of whenever `headless` is actually supported.

I still think this is a bit odd though, since `fallbackToPasword=false` is the case that's not actually implemented right now, and we don't even have an assert for that.t
