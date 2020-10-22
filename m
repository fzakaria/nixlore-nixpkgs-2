From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: 2.10.2 -> 2.10.4 (CVE-2020-15999)
Date: Thu, 22 Oct 2020 10:29:49 +0000
Message-ID: <101199.c714398313@nixpkgs.nixlore.dev>
In-Reply-To: <101199@nixpkgs.nixlore.dev>
References: <101199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101199#issuecomment-714398313
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I decided to apply the [mentioned patch](http://git.savannah.nongnu.org/cgit/freetype/freetype2.git/commit/?id=a3bab162b2ae616074c8877a04556932998aeacd) to `release-20.03` and `release-20.09`, as

- I'm very confident that this patch actually fixes CVE-2020-15999, due to the commit message and the way it is mentioned in freetype Changelog
- I'm very confident that this doesn't break freetype API, as the patch is very simple and doesn't touch function signatures.
- I managed to build `ghostscript` with it.

I commited directly to the release branches as I guess we have to find out wether anything breaks anyway and it should happen fast, as this issue seems to get exploited in the wild.

259b0ce0f7b1c27cedcd1f2af1d9881c8360fe2c, afcf35320d8cdce3f569f611819c302c1b724609
