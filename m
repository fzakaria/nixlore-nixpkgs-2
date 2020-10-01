From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CMake gets rebuilt for cross because of run-time dependency on pkg-config
Date: Thu, 01 Oct 2020 20:51:22 +0000
Message-ID: <99325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99325
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I try to do some weird cross and notice that cmake is being rebuilt. That's odd.

Here's why:

1. pkg-config now has a target-specific wrapper.
2. CMake has long had a run-time dep on package config

So either we give CMake a wrapper too (ugh...) or we just remove pkg-config from `buildDepends` of CMake. I learn towards the latter.

CC @matthewbauer and @LnL7, who I think added the dep?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99325
