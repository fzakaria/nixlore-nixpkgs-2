From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Detecting Malicious Unicode in Source Code and Pull Requests
Date: Tue, 26 Jul 2022 20:04:11 +0000
Message-ID: <182890.c1195924400@nixpkgs.nixlore.dev>
In-Reply-To: <182890@nixpkgs.nixlore.dev>
References: <182890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182890#issuecomment-1195924400
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://semgrep.dev/r?q=generic.unicode.security.bidi.contains-bidirectional-characters

```
$ semgrep --config="r/generic.unicode.security.bidi.contains-bidirectional-characters"
Fetching rules from https://semgrep.dev/registry.
Scanning 1075 files.
  100%|██████████████████████████████████████████████████████████████████████████████████████████|1075/1075 tasks

Some files were skipped or only partially analyzed.
  Scan was limited to files tracked by git.
  Scan skipped: 2 files larger than 1.0 MB, 50 files matching .semgrepignore patterns
  For a full list of skipped files, run semgrep with the --verbose flag.

(need more rules? `semgrep login` for additional free Semgrep Registry rules)

Ran 1 rule on 1075 files: 0 findings.
```

Also if you look into trojan source most editors and even github web ui has been updated to mitigate against this

> This file contains bidirectional Unicode text that may be interpreted or compiled differently than what appears below. To review, open the file in an editor that reveals hidden Unicode characters. [Learn more about bidirectional Unicode characters](https://github.co/hiddenchars)

https://github.com/nickboucher/trojan-source/blob/main/Rust/commenting-out.rs

we could run CI checking this but we have much bigger threats IMO.

e.g. AFAIK we have quite a lot of people with permissions to at-least merge their own PRs, create branches on actual nixos/nixpkgs, and I don't think we have branch protection on master considering there's this issue #118661 (most of the recent pings are false positives)

It'd be interesting if someone could replicate a trojan source style attack with nix since the language might just die when using unescaped bidirectional characters, or even using them properly :shrug:
