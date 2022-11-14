From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: add ROCm and amdvlk tests
Date: Mon, 14 Nov 2022 11:05:12 +0000
Message-ID: <200757.c1313498764@nixpkgs.nixlore.dev>
In-Reply-To: <200757@nixpkgs.nixlore.dev>
References: <200757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200757#issuecomment-1313498764
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your comments!

Good point about hydra, I was not sure if it will run all tests by default.
As you suggested, I added a new attribute `impureTests`, that runs the script, so `$(nix-build -A rocm-opencl-icd.impureTests)` works.

It’s still using a derivation to run the actual test, so that it’s _mostly_ isolated.
Most importantly, the test does not inherit the users environment variables and it runs in an isolated filesystem without the systems `/run/opengl-driver`.

@Madouura, I changed the `/dev/dri/card*` check to accept any card, good point. Get well soon!

[Diff](https://github.com/NixOS/nixpkgs/compare/7c5e0e3f100e2992deb4d652895b70f0e6d895fd..9c23648cb6938a5fdce13265ed36e0fc8ccc2a60) compared to the previous version.
