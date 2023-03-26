From: "tcheneau" <tcheneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samba-tool broken?
Date: Sun, 26 Mar 2023 16:41:37 +0000
Message-ID: <218258.c1484153396@nixpkgs.nixlore.dev>
In-Reply-To: <218258@nixpkgs.nixlore.dev>
References: <218258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218258#issuecomment-1484153396
X-GitHub-Login: tcheneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error here. The derivation is missing the lbd and talloc "packages".

The fix is straightforward and works for me:
`pythonPath = [ python3Packages.dnspython tdb ldb talloc ];`

I'll try submit a MR on unstable, but I need to reproduce the issue on this branch first.
