From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Wed, 02 Aug 2023 12:03:59 +0000
Message-ID: <245322.c1662086133@nixpkgs.nixlore.dev>
In-Reply-To: <245322@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#issuecomment-1662086133
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that most of the eval overhead is due to people making wacky choices for `meta.platforms` (sometimes `isGnu`, sometimes `isLinux`, sometimes `isFoundInMyPersonalPileOfHardware`, etc).  Since they're whitelists rather than blacklists you can't simply logical-OR your dependencies' lists.  So the lists grow uncontrollably.  This is a long-known problem with `meta.platforms`.

In practice, `meta.platforms` is totally useless for anything other than being the default value of `meta.hydraPlatforms`.

So I'm going to leave `meta.platforms`' current shallow behavior and simply treat it as what it is: a synonym for `meta.hydraPlatforms` and nothing more.
