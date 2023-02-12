From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustup: build only with 2/3 of the cores to avoid OOM
Date: Sun, 12 Feb 2023 09:46:21 +0000
Message-ID: <215871.r1294681262@nixpkgs.nixlore.dev>
In-Reply-To: <215871@nixpkgs.nixlore.dev>
References: <215871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215871#pullrequestreview-1294681262
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd prefer we set the required features to `big-parallel` instead to signify the high parallelism and therefore high use of memory/core.

Nix itself could then have an option to limit build cores to 1/2, 2/3 etc. when a derivation is `big-parallel` or we could even have that option in Nixpkgs' stdenv via `getEnv`.

This isn't something we should only be doing in rustup, nor for all users. Rustup surely isn't the only package that needs lots of memory per build core and I shouldn't have to suffer slower builds because some people spec their machines unevenly.
