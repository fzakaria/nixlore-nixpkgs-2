From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sat, 18 Nov 2023 11:19:33 +0000
Message-ID: <247766.c1817480924@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1817480924
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of them are easier to review separately since each update requires wide changes. And while those are probably minority and most could be squashed without making the individual diffs too messy, it is not easy.

I actually did it in some of the past GNOME bumps but merging commit messages manually was pain. We would need:
- detect which commits are safe to merge (ok, nonemast does something similar)
- update commit subjects (automatable)
- merge commit message bodies (maybe just concatenate and move deduplicated trailers to bottom)
- some commits have strict ordering that would need to be preserved if we do not want to break bisection (maybe ensure toposort since updates are usually backwards compatible)

I decided it is too much work for now.
