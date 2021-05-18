From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wally-cli:_remove_unnecessary_line_(zsa/wally-c?= =?utf-8?q?li/pulls/1_has_long_been_m=E2=80=A6?=
Date: Tue, 18 May 2021 18:54:58 +0000
Message-ID: <122730.c843450237@nixpkgs.nixlore.dev>
In-Reply-To: <122730@nixpkgs.nixlore.dev>
References: <122730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122730#issuecomment-843450237
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Does it actually run tests?~~ (edit: got it, the check phase run a linter.)


```
$ nix-build -A wally-cli
…
github.com/zsa/wally-cli
running tests
?       github.com/zsa/wally-cli        [no test files]
installing
…
```

Yes it's fine to include the version change. Setting `doCheck = true` without bumping to a new release/version (or including a patch) does not make sense.

You can squash the two commits together and please format the new one like [`wally-cli: 2.0.0 -> 2.0.1`](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
You can also remove the comment on the version line, it does not add any information :).
