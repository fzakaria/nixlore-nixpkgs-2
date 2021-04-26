From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openboard: init at 1.6.1
Date: Mon, 26 Apr 2021 08:52:12 +0000
Message-ID: <120701.r644401266@nixpkgs.nixlore.dev>
In-Reply-To: <120701@nixpkgs.nixlore.dev>
References: <120701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120701#pullrequestreview-644401266
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some comments:

- The original build script wants to get the exact path to the Qt installation, jumps into it to build the Qt-wide translations etc. I didn't bother with that and just build it manually.
- The original packaging script generates a desktop file, copies all the resources and build results into a local directory, adds some debian-specific information and builds a deb file. I replicated its relevant contents in `makeDesktopItem`, `installPhase` and `postFixup` and didn't change anything about file locations and capitalisations.
- The original build & packaging scripts assumes that the user cloned `OpenBoard` and `OpenBoardImporter` next to each other, then jumps back and forth via relative paths. I just made a separate derivation out of the latter and propagate it because I don't know when and by who (user or by `OpenBoard`) its binary is invoked.
