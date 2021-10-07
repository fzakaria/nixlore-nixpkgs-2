From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: Support sparse checkout
Date: Thu, 07 Oct 2021 15:22:14 +0000
Message-ID: <135881.c937898285@nixpkgs.nixlore.dev>
In-Reply-To: <135881@nixpkgs.nixlore.dev>
References: <135881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135881#issuecomment-937898285
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally I introduced an extra attribute for the purpose of running the tests, but in the end I cut it because it shouldn't be necessary.

You can run them from `nix repl .`

```
nix-repl> :b fetchgit.tests.simple

this derivation produced the following outputs:
  out -> /nix/store/j9yzk4f0z66va8qy31wc46a9k0wvsh7r-nix-source-salted-gy6zpkzq0gmx
```

or `nix build .#fetchgit.tests.simple`.

Neither of these run all tests though, so maybe `packageTests` should be reintroduced. See https://github.com/NixOS/nixpkgs/pull/136022/commits/8651143b791b611ec185fcfed626dff085f7e032
