From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPerlPackage: fix patchShebangs when cross-compiling
Date: Mon, 17 Aug 2020 03:20:55 +0000
Message-ID: <95623.c674634686@nixpkgs.nixlore.dev>
In-Reply-To: <95623@nixpkgs.nixlore.dev>
References: <95623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95623#issuecomment-674634686
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I remember, It is intentional, many perl packets run perl as part of build process.

Yes, packages need miniperl at build time. `perl.dev` is added to `nativeBuildInputs`, which causes miniperl to be added to `$PATH`. `$HOST_PATH`, on the other hand, is only used by `patchShebangs --host`, and therefore must not have miniperl, which is what this PR fixes.
