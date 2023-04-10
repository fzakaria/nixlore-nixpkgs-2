From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Mon, 10 Apr 2023 13:16:40 +0000
Message-ID: <206495.c1501805051@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1501805051
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, weird. Maybe something got OOM-killed and it was confused.

Tried building it several times until I received a different error `ar: reason: No space left on device` which gave me the clue that I forgot that I changed `/tmp` a `tmpfs` which apparently is too small with 4GB (and memory pressure?) for the build. My build with a bigger disk tmpfs is successful and startup works too. Thank you @zhaofengli :)
