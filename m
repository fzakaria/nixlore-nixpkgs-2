From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildGoModule`: Binaries are not stripped by default. Proposal to add `-s -w` ldflags by default
Date: Thu, 01 Sep 2022 06:32:22 +0000
Message-ID: <177698.c1233806785@nixpkgs.nixlore.dev>
In-Reply-To: <177698@nixpkgs.nixlore.dev>
References: <177698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177698#issuecomment-1233806785
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should find out why ours doesn't cover this and fix it.

Just tested this -- our strip produces the same `llvm-dwarf-dump --all` output that a Go-stripped binary does.

Did our strip at one point not work fully, or is that speculation? Did we all (as in, Alpine and us) just add the flags for completeness, when they were actually extraneous since we strip at the end? Or were they needed at some point to fully strip debug info?
