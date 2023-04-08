From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sat, 08 Apr 2023 06:03:37 +0000
Message-ID: <178717.c1500801878@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#issuecomment-1500801878
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The equivalent of that is --cores.

I just remembered that nix-build has --check, which is perhaps the
easiest:

    ❯ hyperfine --warmup 1 "nix-build --check -A hello '<nixpkgs>'"
    Benchmark 1: nix-build --check -A hello '<nixpkgs>'
    Time (mean ± σ):      9.452 s ±  0.094 s    [User: 0.117 s, System: 0.040 s]
    Range (min … max):    9.324 s …  9.605 s    10 runs
