From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: no longer reproducible
Date: Wed, 17 May 2023 15:35:24 +0000
Message-ID: <227800.c1551623000@nixpkgs.nixlore.dev>
In-Reply-To: <227800@nixpkgs.nixlore.dev>
References: <227800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227800#issuecomment-1551623000
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be because Nix has silently decided to not run my kernel build in its sandbox (https://github.com/NixOS/nix/issues/8165) -- would be useful to check if someone can repro in a build that they can guarantee is sandboxed. Otherwise I'll check tomorrow or on friday.

(These build-id-only differences are very likely caused by file path leakage into debug symbols, then the debug symbols get stripped but only after they've been taken into account for build-id computation.)
