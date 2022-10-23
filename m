From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between pandoc-crossref and haskell-language-server (libHShaddock)
Date: Sun, 23 Oct 2022 16:17:25 +0000
Message-ID: <197389.c1288147090@nixpkgs.nixlore.dev>
In-Reply-To: <197389@nixpkgs.nixlore.dev>
References: <197389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197389#issuecomment-1288147090
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Phew, that’s a weird one. I am quite uncertain about the problem, but my best guess is that we have a reproducibility issue here. Maybe two darwin builders somehow have two subtly different versions of the same haddock library? Which causes a clash because normally this should be the same file and merging it shouldn’t be an issue. If that’s the right guess, then this would be very annoying, but at least transient.
I don‘t believe this is very package specific, but maybe someone else knows more about this.
