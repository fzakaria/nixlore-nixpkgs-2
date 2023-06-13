From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 1.15.0 -> 1.27.0
Date: Tue, 13 Jun 2023 13:31:27 +0000
Message-ID: <235466.c1589325241@nixpkgs.nixlore.dev>
In-Reply-To: <235466@nixpkgs.nixlore.dev>
References: <235466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235466#issuecomment-1589325241
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @reckenrode! Did you try run `semgrep`? e.g. `./result/bin/semgrep scan --metrics off --lang yaml --config 'r/generic.unicode.security.bidi.contains-bidirectional-characters'`

This is what I get running that command. It looks like it works.

(Edit: Updated the output. I previously went back to the cached output from the `nixpkgs-review` after I had exited the shell. I reran the review and ran it from the resulting shell to get the below output.)

```console
$ ./results/semgrep/bin/semgrep  scan --metrics off --lang yaml --config 'r/generic.unicode.security.bidi.contains-bidirectional-characters'


┌─────────────┐
│ Scan Status │
└─────────────┘
  Scanning 35634 files tracked by git with 1 Code rule:
  Scanning 1220 files.
  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 100% 0:00:00


┌──────────────┐
│ Scan Summary │
└──────────────┘
Some files were skipped or only partially analyzed.
  Scan skipped: 2 files larger than 1.0 MB, 89 files matching .semgrepignore patterns
  For a full list of skipped files, run semgrep with the --verbose flag.

(need more rules? `semgrep login` for additional free Semgrep Registry rules)

Ran 1 rule on 1220 files: 0 findings.
If Semgrep missed a finding, please send us feedback to let us know!
  $ semgrep shouldafound --help

```
