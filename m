From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PCSX2 GUI functions poorly on Sway
Date: Wed, 16 Dec 2020 08:05:33 +0000
Message-ID: <104850.c745876531@nixpkgs.nixlore.dev>
In-Reply-To: <104850@nixpkgs.nixlore.dev>
References: <104850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104850#issuecomment-745876531
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GovanifY yeah, I also thought about that. But this would not change much. We could either:

* Do nothing and rely on users overriding the derivation on their own. This would mean that we are still shipping a broken package by default. This is a doable approach but with something as big as the software renderer not working, this is not acceptable.
* Add a config option. This is might sound less intrusive than another package but it actually is not. It is more complex, easier to miss, has less features (does not allow to install both versions at once) and is not that clear. Once we remove the option we would still have the same problem of supporting it, with the downside that removing a derivation will be immediately noticed and understood by a user which does not hold true for the config option.
