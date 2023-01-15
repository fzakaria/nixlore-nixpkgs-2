From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: 1.19.3 -> 1.24.3
Date: Sun, 15 Jan 2023 18:01:29 +0000
Message-ID: <197762.c1383213647@nixpkgs.nixlore.dev>
In-Reply-To: <197762@nixpkgs.nixlore.dev>
References: <197762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197762#issuecomment-1383213647
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased the branch on master and used your proposed commit as base. Then I noticed that the symlink `$out/bin/plugins` is broken because `$out/share/imhex/plugins` did not exist. I changed it to `$out/lib/imhex/plugins`, but then imhex showed an error at startup that the same built-in plugin was loaded twice. So finally, I removed the `$out/bin/plugins` symlink altogether as it doesn't seem to be necessary (it is probably an *additional* location where plugins can be loaded from).

The `postBuild` step works as you suggested, but so does it -- for me at least on x86_64-linux -- with `postInstall`, too. I do not get an error. Please try to build this and let me know if you still get the permission error. If so, I'll change it back to `postBuild`.
