From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conserver: init at 8.2.7
Date: Wed, 17 Aug 2022 11:02:27 +0000
Message-ID: <181543.c1217860524@nixpkgs.nixlore.dev>
In-Reply-To: <181543@nixpkgs.nixlore.dev>
References: <181543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181543#issuecomment-1217860524
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I could have used this a few weeks ago.

Please don't vendor the patch - just fetchpatch it from upstream with a comment concerning when we can drop it again.

As for `lib.optional foo "with-foo=true"` and friends, we generally recommend `lib.optionals foo [ "with-foo=true" ]` instead as `optional` will fail in non-obvious ways if passed as list, where as `optionals` will simply blow up if not passed a list.
