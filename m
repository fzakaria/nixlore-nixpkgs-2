From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Fri, 29 Sep 2023 05:03:15 +0000
Message-ID: <231951.c1740318471@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1740318471
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @Ericson2314, could I bother you with my situation w.r.t to cross? I have been trying multiple things to perform cross compilation of my UEFI drv without reimporting nixpkgs and I am trying to keep the right semantic (not lying on what is the UEFI drv) and reusing the fast cross API for rustc.

But in the end I am stuck because I feel like I need to recompute all the stages of my special host UEFI stdenv to feed them to rustc so that it picks up correctly the right CC (Clang) instead of GCC and this means rebuilding pkgs[A][B] for the classical A x B.

Before going through this, I'd like your opinion as one of the architect of all of this as I feel like this may end up being worse than reimporting nixpkgs in terms of maintenance.
