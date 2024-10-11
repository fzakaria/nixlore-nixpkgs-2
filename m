From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang uses incorrect target triple when building IR/bitcode
Date: Fri, 11 Oct 2024 09:08:20 +0000
Message-ID: <259386.c2406975172@nixpkgs.nixlore.dev>
In-Reply-To: <259386@nixpkgs.nixlore.dev>
References: <259386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259386#issuecomment-2406975172
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory, cc-wrapper shouldn't pass its own `target` if you provide it manually. You can verify this by running the commands again with `NIX_DEBUG=1` in the environment set. The wrapper always passes the same resource dir, though, this is by design. nixpkgs is designed to be used as a consistently configured package set of packages for a specific platform, multiple targets requires mixing multiple nixpkgs instances. This means that in theory using your triple in the `crossSystem` argument to nixpkgs should give you a cc wrapper that works as expected (given nixpkgs adequately supports the platform).
