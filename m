From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_21: install from distpack archive
Date: Wed, 20 Sep 2023 23:49:09 +0000
Message-ID: <254497.c1728564876@nixpkgs.nixlore.dev>
In-Reply-To: <254497@nixpkgs.nixlore.dev>
References: <254497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254497#issuecomment-1728564876
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be because we set `GOOS`/`GOARCH` to targetPlatform, and before this change there was [`preInstall` phase](https://github.com/NixOS/nixpkgs/blob/e67b7b6ab5e1c8055597d5c02ad6d3c489f0f134/pkgs/development/compilers/go/1.21.nix#L140-L155) that instead kept the binaries for hostPlatform when cross-compiling.

That worked because Go builds binaries for both local and cross system and we could choose which to keep. However, Go is a cross-compiler so `targetPlatform` only makes sense for setting `CXX`/`CC_FOR_${GOOS}_${GOARCH}` where GOOS/GOARCH are inferred from `targetPlatform` (see also https://golang.org/cl/76018).

I’m working on a fix for this, I’ll make a PR soon.
