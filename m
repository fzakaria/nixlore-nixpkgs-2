From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rippled: unbreak build
Date: Thu, 06 May 2021 19:55:14 +0000
Message-ID: <121950.c833817928@nixpkgs.nixlore.dev>
In-Reply-To: <121950@nixpkgs.nixlore.dev>
References: <121950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121950#issuecomment-833817928
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121950` at 5abef89e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- rippled <https://gist.github.com/d2fddf9f11a2b790263d91cd0019ed19>

  1 package skipped due to time constraints:

- rippled-validator-keys-tool

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/servers/rippled/default.nix:156:3:
```
    |
156 |   checkPhase = ''
    |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
