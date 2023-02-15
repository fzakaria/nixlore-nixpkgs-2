From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Wed, 15 Feb 2023 09:40:02 +0000
Message-ID: <214906.c1431023289@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#issuecomment-1431023289
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I have come to the conclusion that it's not feasible to nixpkgs-review this, as there's too much unrelated broken stuff and too much churn.  But I have fixed lots of the packages that will now need to depend on wayland-scanner, by testing everything that needs wayland-protocols.  This won't be exhaustive, as some packages that build only their own Wayland protocols rather than any upstream ones won't be found, but those are hopefully rare and I don't think there's a better way to find those than just waiting for them on Hydra in staging-next.  They're extremely simple to fix when found, anyway.

I'll still check for cross-compilation regressions for all the packages I've changed here before I undraft.
