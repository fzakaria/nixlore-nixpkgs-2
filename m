From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reanimate-svg: disable tests & unmark broken
Date: Thu, 23 Jun 2022 09:38:38 +0000
Message-ID: <178511.c1164183228@nixpkgs.nixlore.dev>
In-Reply-To: <178511@nixpkgs.nixlore.dev>
References: <178511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178511#issuecomment-1164183228
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout I tested some more and I’m 99% certain that the issue is with `rsvg-convert`. I bundled the Nixpkgs-built `rsvg-convert` with `nix bundle` and copied it to my Ubuntu VM, and the exact same tests fail.

I also checked the source SVG files passed through `reanimate-svg`, and they’re the same on both systems.

This is either due to a bug or feature introduced in newer versions, or due to the Nixpkgs version of `librsvg` being broken itself.
