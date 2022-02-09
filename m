From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Wed, 09 Feb 2022 19:22:36 +0000
Message-ID: <158034.c1034111849@nixpkgs.nixlore.dev>
In-Reply-To: <158034@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#issuecomment-1034111849
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we just tested simple concatenation of wordlists for `look` (which seems the main use case in the linked issue?), and it doesn't work. confused `look` requires the word list to be sorted to function, so this module has to sort its word lists as well. (and if we have to use more complicated methods of building the final wordlist we can also insert a `\n` between two files, obviating the need for a trailing `\n` on every file)
> 
> apart from that this module does look good now though.

No worries, I just think this means I can't use `pkgs.concatText` anymore, but that's not a big deal.  It also gives me the chance to make damn sure that all of the whitespace is right, and there's no leading/trailing space and there's no empty lines.  `awk 1` is there to concatenate the files while adding newlines between files if needed.  Fewer footguns.
