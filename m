From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Filebot
Date: Thu, 06 Jul 2023 23:18:36 +0000
Message-ID: <241821.c1624423162@nixpkgs.nixlore.dev>
In-Reply-To: <241821@nixpkgs.nixlore.dev>
References: <241821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241821#issuecomment-1624423162
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with the original source was that they frequently updated it without changing the version number in the URL and thus the hash would not match anymore. I've just verified that the build using archive.org is working again.

I guess we could add the filebot.net source as a fallback to `fetchurl`'s `srcs`, but I wouldn't want to make it the primary source since I think `fetchurl` doesn't try other URLs in case of a hash mismatch.
