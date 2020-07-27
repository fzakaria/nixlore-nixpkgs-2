From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildGoModule: allow modSha256
Date: Mon, 27 Jul 2020 14:29:26 +0000
Message-ID: <93624.c664430865@nixpkgs.nixlore.dev>
In-Reply-To: <93624@nixpkgs.nixlore.dev>
References: <93624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93624#issuecomment-664430865
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you mention this in `doc/languages-frameworks/go.xml`?

I'll add something to the docs if we decide to go with this PR.

> What is the difference between this and `vend`?

It's a simpler tool. It doesn't wrap `go` commands, it just copies files.

Downside is that it is a simple tool and we need to tell it to what to copy. Also, if we ever need to add more file types for whatever reason we may end up having to fix hashes because if those new file types exist in current packages they weren't being copied. 

I'm not sure if this is better approach than `vend` or not, if we can get the `replace` problems fixed it may be better to stick with `vend`.
