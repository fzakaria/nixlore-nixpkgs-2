From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Wed, 16 Nov 2022 19:57:46 +0000
Message-ID: <199599.c1317593468@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1317593468
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that we don't need to parse elf at all: we can simply append a string and then append its length (and then start by reading the length). I don't really understand the precise requirement of "being able to rebuild nixos workout network access" and I expect that random other changes could break it without anyone realizing. I would like us to at the very least have a description of what is the property we want to preserve (and at best tests that check that property) before we do things whose only goal is to preserve that property.

If we append the length the end or have the length from the elf file does not make a big difference here, does it? In fact reading backwards seems a bit more complex as it requires some seeks.
`being able to rebuild nixos workout network access`: It means that one does not need to download any packages to install a basic nixos (i.e. gcc/binutils) but instead it works from the installer itself. But I think in general the idea was that the installation closure should not also include a full stdenv with all its tools.
