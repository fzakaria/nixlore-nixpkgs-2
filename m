From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building an custom install ISO with flakes
Date: Fri, 25 Jun 2021 18:45:44 +0000
Message-ID: <128130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128130
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'd been trying to build a custom boot ISO based on the NixOS manual and finding that setting that up as a proper package is tricky. The best solution I'd come up with was to fork nixpkgs, since the instructions suggest passing explicit paths to `nix build`, and I found that trying to reference nixpkgs from my own project was fraught.

Asking in Matrix, it was suggested that this might be a good application of Flakes, and since I've wanted to play with that anyway, I started to take that on.

I think the crux of the problem is that the installer modules aren't exported from the nixpkgs flake - or not in any way that I can find, or that flakes can't reach into their parent flakes and access files, only values that have been exported.

In researching this issue, I've come across https://nixos.wiki/wiki/Creating_a_NixOS_live_CD, which may be what I base my next effort on, but I'm sad to have to abandon Flakes for this.

I think a solution would look like one of:
1. I learn how to access the installer modules via Flakes; possibly there's a documentation change I could contribute
2. Flakes make files available the way that legacy Nix can `<nixpkgs/dig/into/files/and/access/them.nix>`
3. The nixpkgs Flake (or a NixOS flake in the nixpkgs repo?) exports the installer modules for use.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128130
