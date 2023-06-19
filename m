From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.Libsystem: fix existing file error during build
Date: Mon, 19 Jun 2023 18:08:31 +0000
Message-ID: <237348.r1486657362@nixpkgs.nixlore.dev>
In-Reply-To: <237348@nixpkgs.nixlore.dev>
References: <237348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237348#pullrequestreview-1486657362
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce the error we need to rebuild `darwin.Libsystem` with Coreutils 9.3. These aren't an explicit dependency but come from `stdenv`. As reckenrode pointed out, the `stdenv`, probably erroneously, inherits Coreutils from the previous stage in each stage. This means `stdenv` just has the Coreutils from the bootstrap tarball at the point where `darwin.Libsystem` gets built. The final `stdenv` does have the proper Coreutils tools but similarly inherits `darwin.Libsystem` so it never ends up being built with the latest Coreutils.

However, since the final `stdenv` does have the correct version of Coreutils we can just rebuild against that, `nix-build --pure --no-out-link -E 'with (import ./. {}); darwin.Libsystem.override { inherit stdenv; }`.
