From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update and fix Linphone
Date: Wed, 13 Apr 2022 13:40:48 +0000
Message-ID: <157178.c1098065290@nixpkgs.nixlore.dev>
In-Reply-To: <157178@nixpkgs.nixlore.dev>
References: <157178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157178#issuecomment-1098065290
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this particular segfault: `bctoolbox` was missing `decaf` (an elliptic curve library) which in turn made `lime` unusable.

Registration on sip.linphone.org and encrypted audio/video calls seem to be working now. I still have a segfault related to chat messages.

I also noticed that we (nixpkgs) use upstream `libmatroska` and `soci`, which apparently builds, but Linphone has vendored versions of those libraries with differences that I have yet to investigate. It could prove to be an issue if the patches introduced by my colleagues in those libraries are Linux-related.
