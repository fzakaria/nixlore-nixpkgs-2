From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: if langAda then propagate brokenness from gnatboot
Date: Tue, 24 May 2022 08:20:46 +0000
Message-ID: <173813.c1135559823@nixpkgs.nixlore.dev>
In-Reply-To: <173813@nixpkgs.nixlore.dev>
References: <173813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173813#issuecomment-1135559823
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we really need this; ideally GNAT never regresses again. A fix for the GNAT 6 problem is in staging, the thing we should do is search for a replacement for gnatboot: Gentoo doesn't use it anymore and has even deleted it from its mirrors. I have no clue what debian does (maybe the previous version of the package?).

Gentoo uses gnat-community / gnat-gpl from AdaCore, but I don't think their bindist useable for our purposes, really: It requires running some kind of installer that depends on a bunch of libraries, including X11 and dbus – so this would be a painful bootstrapping chain.

I wonder if you may have any insight?
