From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Sat, 17 Aug 2024 14:23:07 +0000
Message-ID: <222407.c2294873782@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#issuecomment-2294873782
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a build error with `nix build .#pkgsCross.aarch64-multiplatform.beam.packages.erlang_25.erlang` involving `modemmanager`, which comes in from GTK and wxWidgets. But `nix build .#pkgsCross.aarch64-multiplatform.erlang_nox` built successfully.

Going to test removing `zlib`  from inputs. Not sure if it used to be required, and dependencies changed in OTP since I started this PR, or what exactly. I'll also test other versions of OTP, and if all looks good I'll squash down the commits.
