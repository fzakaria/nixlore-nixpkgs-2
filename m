From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Tue, 12 Apr 2022 20:32:54 +0000
Message-ID: <165477.c1097189039@nixpkgs.nixlore.dev>
In-Reply-To: <165477@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#issuecomment-1097189039
X-GitHub-Login: rbreslow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only small downside is that static linking won't work if you link against system libopenjp2.

Nix discourages static linking. At a high level, Nix caches different shared library versions in the [Nix store](https://nixos.org/manual/nix/stable/introduction.html) and reuses them across all your packages. Folks shouldn't be consuming this build of dcm2niix outside of Nix (although it's possible for Nix to produce a statically-linked binary for GitHub releases, etc.).
