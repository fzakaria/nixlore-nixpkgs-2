From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Sun, 09 Jul 2023 07:54:53 +0000
Message-ID: <241870.c1627639515@nixpkgs.nixlore.dev>
In-Reply-To: <241870@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1627639515
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

☝️ The changes in this PR now have the `sgr 0` related groff requests removed from `site.tmac`.

@trofi can you build another `system` to verify that said removal fixes the man-db issues [you reported earlier](https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1624244815)?

ℹ️ [This mail thread](https://lists.gnu.org/archive/html/groff/2023-07/msg00068.html) from the groff mailing list goes a bit into the history of where changes to `site.tmac` (may) have originated from. I found it an entertaining and interesting read.

Glad to you share my view on the upstream recommendation, @toonn.

❓ What other Nix folks or channels should be made aware of this proposed change, so people can chime in with their expertise?

❓ Are the changes in `site.tmac` worthy of a mention in the release notes?

Additionally I'd like to introduce a `useA4Paper` option (open to naming suggestions) to the groff package, which effectively passes `PAGE=A4` in the `configureFlags` when enabled to make the default groff papersize for typesetting output devices A4 instead of letter. I believe this will be helpful to 🇪🇺 folks, like me, who prefer A4 over letter.
❓ Would Nixpkgs maintainers prefer this to be a separate commit or PR or would it be acceptable to include this addition in this PR?
