From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Mon, 23 Oct 2023 09:40:49 +0000
Message-ID: <257229.c1774807794@nixpkgs.nixlore.dev>
In-Reply-To: <257229@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#issuecomment-1774807794
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One way to dodge the bikeshedding would be to add an `--option log-filter` to `nix`. Whatever you set that option to is run in a separate sandbox; it receives the builder's stdout/stderr, and its stdout/stderr is what is written to the logfile.

Great idea! Maybe it's worth considering to not to take plain stdout/stderr as input, but the structured ["internal-json" log format](https://nixos.org/manual/nix/stable/command-ref/nix-build#opt-log-format) that tools like @maralorn's [nix-output-monitor](https://github.com/maralorn/nix-output-monitor) use successfully.
