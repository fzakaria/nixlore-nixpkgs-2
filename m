From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long boot with devices with ":" in path
Date: Tue, 19 Dec 2023 00:22:54 +0000
Message-ID: <249836.c1861903990@nixpkgs.nixlore.dev>
In-Reply-To: <249836@nixpkgs.nixlore.dev>
References: <249836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249836#issuecomment-1861903990
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it safe to simply revert your patch to `waitDevice`?

Unfortunately no, because many people's auto-generated configs still use the ':' separator.
It's something I think we'll have to do at some point though.
I think the better option may be to omit a warning if it's being used (i.e: using bcachefs) until 24.05, backport that to 23.11, and remove it in 24.05.
