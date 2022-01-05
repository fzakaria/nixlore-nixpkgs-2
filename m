From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgs.path: Avoid copying when used via flake
Date: Wed, 05 Jan 2022 13:43:32 +0000
Message-ID: <153594.c1005696738@nixpkgs.nixlore.dev>
In-Reply-To: <153594@nixpkgs.nixlore.dev>
References: <153594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153594#issuecomment-1005696738
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was that without the flake?

With the flake, it should use `outPath`, which is a string with context, so that should be efficient.
Without the flake, it defaults to a `path` is a "path value" such that `isStorePath path == false`, at least when using a local checkout. I think this is where it went wrong? Or maybe I was holding it wrong again.

I've pushed a commit. It's really kind of a flake-only optimization now, unless someone cares to set `config.path`.
