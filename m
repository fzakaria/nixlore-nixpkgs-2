From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimPackages cross-compilation fix
Date: Fri, 27 May 2022 12:55:22 +0000
Message-ID: <174601.c1139592773@nixpkgs.nixlore.dev>
In-Reply-To: <174601@nixpkgs.nixlore.dev>
References: <174601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174601#issuecomment-1139592773
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The compiler should be built for `hostPlatform`, sure, but it should produce code for the `targetPlatform` *always*, this is nixpkgs assumption. The target prefix should be `targetPlatform` and if nim is multi target, we should (at least for the purposes of building derivations in nixpkgs) add a wrapped nim that passes the appropriate flags to fix the current `targetPlatform` (like we do for clang).
