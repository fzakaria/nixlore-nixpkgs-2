From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lxml: 4.5.0 -> 4.5.2
Date: Mon, 13 Jul 2020 23:53:33 +0000
Message-ID: <92648.c657887730@nixpkgs.nixlore.dev>
In-Reply-To: <92648@nixpkgs.nixlore.dev>
References: <92648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92648#issuecomment-657887730
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh would you know why this fails? https://github.com/NixOS/nixpkgs/pull/92648/checks?check_run_id=866317340

related code:
```
  # Remove .pytest_cache when using py.test in a Nix build
  setupHook = writeText "pytest-hook" ''
    pytestcachePhase() {
        find $out -name .pytest_cache -type d -exec rm -rf {} +
    }
    preDistPhases+=" pytestcachePhase"
  '';

```
fails on non linux-x86-64
