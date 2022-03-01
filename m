From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos-unstable_blocked_on_evaluation_error_=E2=80=9Cerror:_?= =?utf-8?q?unexpected_EOF_reading_a_line=E2=80=9D?=
Date: Tue, 01 Mar 2022 18:20:57 +0000
Message-ID: <162317.c1055726933@nixpkgs.nixlore.dev>
In-Reply-To: <162317@nixpkgs.nixlore.dev>
References: <162317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162317#issuecomment-1055726933
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system, with the version of hydra-unstable in nixpkgs, `hydra-eval-jobs -I . nixos/release-combined.nix --option allow-import-from-derivation false --verbose` dies with

```
error: aggregate job 'tested' references non-existent job 'nixos.tests.nano.x86_64-linux'
```

presumably due to

- #161707

With the newer version of hydra-unstable from #160202, this isn’t fatal to `hydra-eval-jobs` (NixOS/hydra#1025), though I’m guessing it would still be channel-blocking.
