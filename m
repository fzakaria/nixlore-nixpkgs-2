From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fix hook-tmpl patch
Date: Fri, 15 Jul 2022 10:51:41 +0000
Message-ID: <181299.r1040134620@nixpkgs.nixlore.dev>
In-Reply-To: <181299@nixpkgs.nixlore.dev>
References: <181299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181299#pullrequestreview-1040134620
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Big fan of this change.
Two things though:
 - the installed hook won't be an platform-independent script anymore (probably ok)
 - pre-commit may be garbage collected

Both can be alleviated by preferring the `pre-commit` from `PATH`, i.e. appending to `PATH` calling an absolute path. However, the GC problem can only be solved by putting a GC root symlink next to the hook file. That symlink should be removed when uninstalling hooks as well.
