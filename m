From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pg_selfupdate doesn't build with postgresql-16 on macos
Date: Mon, 02 Oct 2023 17:08:08 +0000
Message-ID: <257827.c1743423424@nixpkgs.nixlore.dev>
In-Reply-To: <257827@nixpkgs.nixlore.dev>
References: <257827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257827#issuecomment-1743423424
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The broad pattern is that pg15 builds output `.so` files and pg16 builds ouput `.dylib` files and the derivations assume `.so`. Yes, the derivations could be fixed to use `pkgs.hostPlatform.extensions.sharedLibrary`, rather than assuming `.so`, but it's probably cleaner to configure the builds (by default). Plus, I haven't investigated _every_ failure; there may be other issues.

The builds of all the extensions are [Build failures (and successes) for postgres extensions](https://gist.github.com/dbaynard/4af11b18b78573fe71eaf3921160548b) (taken from the PostgREST comment linked above).
