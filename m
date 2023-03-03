From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofumpt: 0.3.1 -> 0.5.0
Date: Fri, 03 Mar 2023 12:50:57 +0000
Message-ID: <196716.c1453486931@nixpkgs.nixlore.dev>
In-Reply-To: <196716@nixpkgs.nixlore.dev>
References: <196716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196716#issuecomment-1453486931
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 196716` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gofumpt

Release info: https://github.com/mvdan/gofumpt/releases/tag/v0.4.0

Changelog
> This release is based on Go 1.19's gofmt, and requires Go 1.18 or later.
> We recommend building gofumpt with Go 1.19 for the best formatting results.
>
> The jump from Go 1.18 brings diffing in pure Go, removing the need to exec diff,
> and a small parsing speed-up thanks to go/parser.SkipObjectResolution.
>
> The following formatting fixes are included as well:
>
> - Allow grouping declarations with comments - https://github.com/mvdan/gofumpt/issues/212
> - Properly measure the length of case clauses - https://github.com/mvdan/gofumpt/issues/217
> - Fix a few crashes found by Go's native fuzzing

---

My testing:
- formatting of simple go file works, including `-l` and `-d`
- example from https://github.com/mvdan/gofumpt/issues/217 (fixed by release) confirmed to be fixed
- running with empty PATH works successfully, confirming that `diff` is not required
