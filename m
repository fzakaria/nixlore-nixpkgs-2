From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capstone: 4.0.2 -> 5.0.1
Date: Sun, 03 Sep 2023 11:46:13 +0000
Message-ID: <252945.c1704258670@nixpkgs.nixlore.dev>
In-Reply-To: <252945@nixpkgs.nixlore.dev>
References: <252945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252945#issuecomment-1704258670
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new cmake-based build doesn't like building both static and shared libs at the same time (fair enough I guess), but the default appeared to change to not building the shared lib over this release.

So have made choice of building shared lib mostly obey `stdenv.hostPlatform.isStatic` (while being overridable), and stopped the python package insisting on finding the static lib.
