From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-svn may return wrong hash due to keyword substitution
Date: Sun, 13 Dec 2020 10:22:18 +0000
Message-ID: <101600.c743984217@nixpkgs.nixlore.dev>
In-Reply-To: <101600@nixpkgs.nixlore.dev>
References: <101600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101600#issuecomment-743984217
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding that setting TZ env var to UTC indeed fixes this particular problem on my machine:
```
$ TZ=/usr/share/zoneinfo/UTC nix-prefetch-svn https://svn.code.sf.net/p/ctags/code/trunk 816
svn: warning: cannot set LC_CTYPE locale
svn: warning: environment variable LANG is en_US.UTF-8
svn: warning: please check that your locale name is correct
svn: warning: cannot set LC_CTYPE locale
svn: warning: environment variable LANG is en_US.UTF-8
svn: warning: please check that your locale name is correct
svn revision is 816
hash is 0jmbkrmscbl64j71qffcc39x005jrmphx8kirs1g2ws44wil39hf
path is /nix/store/dvrx54bbzkjjrgb14gk6pq4g1j5xy6hw-code-r816
0jmbkrmscbl64j71qffcc39x005jrmphx8kirs1g2ws44wil39hf
```
