From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam-run: can't use MIT shared memory
Date: Fri, 15 Jan 2021 20:20:57 +0000
Message-ID: <104412.c761177606@nixpkgs.nixlore.dev>
In-Reply-To: <104412@nixpkgs.nixlore.dev>
References: <104412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104412#issuecomment-761177606
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, actually it makes sense, the `steam-run` package is defined via `steam-run = steam.run`, and the `passthru.run ` creates a [new buildFhsUserEnv](https://github.com/NixOS/nixpkgs/blob/f1b3f7ab1a7f6372192bf4730fb315f81e9407e8/pkgs/games/steam/fhsenv.nix#L292). So I guess we should add all unshare code inside this new `buildFhsUserEnv`
