From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix broken genJqSecretsReplacementSnippet for jq 1.7
Date: Fri, 29 Sep 2023 00:03:39 +0000
Message-ID: <257932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257932
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jq 1.7 updated it's behaviour and now throws an error if the first argument is an empty string. It now needs "." to pass the input through.

## Description of changes

The jq update to 1.7 broke this utility function because passing an empty argument in the case
of no defined secrets does not work anymore.
jq 1.6, when given the "" command, just returns its input.
jq 1.7, when given the "" command, returns an error suggesting using ".".

I tested this with my local gitlab installation, which was broken because i had the default gitlab-workhorse configuration.

## Things done
- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257932
base-commit: 664313df028dac65963a3271c1655f6f5023f31b
