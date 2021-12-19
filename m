From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vscode-with-extensions: allow extensions from user home
Date: Sun, 19 Dec 2021 22:21:22 +0000
Message-ID: <151219.c997472120@nixpkgs.nixlore.dev>
In-Reply-To: <151219@nixpkgs.nixlore.dev>
References: <151219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151219#issuecomment-997472120
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That might be an option, the current version doesn't build on macOS, but previous versions did so maybe the fix isn't too hard: https://github.com/rpodgorny/unionfs-fuse/issues/101.

But I think rather than going down that path, it's simpler to make the codepath requiring fuse conditional, and only have it on linux: since fuse on macOS requires a separate kernel extension, it shouldn't be required anyway, and it should still be possible for the user to use vscode with extensions not from the home directory without it.
