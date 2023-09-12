From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: use lib.systems.equals for crossSystem
Date: Tue, 12 Sep 2023 14:57:10 +0000
Message-ID: <254763.c1715890309@nixpkgs.nixlore.dev>
In-Reply-To: <254763@nixpkgs.nixlore.dev>
References: <254763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254763#issuecomment-1715890309
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/NixOS/nixpkgs/pull/237427

I think setting `crossSystem` just here in `pkgs/top-level/default.nix` to `localSystem` depending on the `lib.system.equals` result should preserve equality for `buildPlatform` and `hostPlatform` wrt `localSystem` and `crossSystem` across Nixpkgs since it is the main import entrypoint.
