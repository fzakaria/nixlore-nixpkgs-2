From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsStatic.cachix` fails to build
Date: Sat, 10 Sep 2022 08:47:30 +0000
Message-ID: <188401.c1242671304@nixpkgs.nixlore.dev>
In-Reply-To: <188401@nixpkgs.nixlore.dev>
References: <188401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188401#issuecomment-1242671304
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've determined that the actual culprit for the immediate failure is https://github.com/hercules-ci/hercules-ci-agent/issues/447.

To confirm this, I've made an incorrect & quick workaround which reveals the next problem: Nix doesn't seem to install its libraries when built statically, so even if we have the correct pkg-config executable, finding the required libraries will fail.

See also https://github.com/NixOS/nix/issues/7021.
