From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-policy-agent: build wasm file from source
Date: Sun, 16 Jul 2023 16:23:32 +0000
Message-ID: <243822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243822
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Upstream repo includes a pre-built [opa.wasm](https://github.com/open-policy-agent/opa/blob/main/internal/compiler/wasm/opa/opa.wasm) file (and a corresponding generated [opa.go](https://github.com/open-policy-agent/opa/blob/main/internal/compiler/wasm/opa/opa.go) file). They will be added to the binary upon using `opa_wasm` tag.

## Solution

We should build that wasm file from source, if possible. The source code and Makefile for it is under [wasm/](https://github.com/open-policy-agent/opa/tree/main/wasm) directory. I'm having a hard time making it built on AlpineLinux though. My attempt can be viewed at https://gitlab.alpinelinux.org/alpine/aports/-/merge_requests/45318/diffs.

Side note: there is a variable `github.com/open-policy-agent/opa/internal/report.ExternalServiceURL` which controls where the binary will send background version checks. I'd love to see it being disabled (https://www.openpolicyagent.org/docs/latest/privacy/#external-service).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243822
