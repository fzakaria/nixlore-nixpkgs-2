From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.libobjc: 1.9 -> 2.0
Date: Wed, 17 Jun 2020 21:56:25 +0000
Message-ID: <90017.c645646525@nixpkgs.nixlore.dev>
In-Reply-To: <90017@nixpkgs.nixlore.dev>
References: <90017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90017#issuecomment-645646525
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already had this, see #62464. I reverted it in #79175, because it broke SOGo and nothing else seems to really profit from it. _Ideally_ SOGo would just be made to work, but if you look at the changelog, this release introduces a new major ABI (after several decades) and does lots of low-level things. I'm not sure any major distribution ships with this release yet, so the SOGo <-> libobjc2 2.0 incompatibility might be either upstream in SOGo or libobjc2 and it's just that nobody noticed yet. That or we could be doing something wrong. Considering how much gnustep doesn't want to work the way nix works, this isn't that unlikely.

Anyways: long story short, I'm against merging this, for now.
