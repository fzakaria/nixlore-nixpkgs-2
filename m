From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [22.05] Miscellaneous security patches/backports
Date: Fri, 26 Aug 2022 01:53:11 +0000
Message-ID: <187893.r1086290672@nixpkgs.nixlore.dev>
In-Reply-To: <187893@nixpkgs.nixlore.dev>
References: <187893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187893#pullrequestreview-1086290672
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Do you mind collapsing the Go bumps into one commit per version? For example, take [go_1_17: 1.17.10 -> 1.17.11](https://github.com/NixOS/nixpkgs/pull/187893/commits/614665a7eec607164b9a8dddfbefee91a644dc6b), [go_1_17: 1.17.11 -> 1.17.12](https://github.com/NixOS/nixpkgs/pull/187893/commits/2c3222bcc088741c2f78bd6998e21cb540d80b04), and [go_1_17: 1.17.12 -> 1.17.13](https://github.com/NixOS/nixpkgs/pull/187893/commits/245c28bdc7e24281b1398404ff7ec08d33d1f118), and make one commit titled `go_1_17: 1.17.10 -> 1.17.13`. I think it's a lot of extra noise for no good reason, though I'm open to discussing this if you think I'm being overly nitpicky.

(I'd suggest the same for rsync, but keeping those separated might be good since it's \<bump>, \<refactor>, \<bump>. That first commit can be removed, though it's probably not worth the effort.)

Also, please cherry-pick bf0aa680881de6d6523b73b35b3f66977ded3c93. (Sandro's refactor re-added this when it was removed in the previous bump, presumably because it was older than that bump.)
