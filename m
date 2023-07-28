From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.xcode: add automated download helper
Date: Fri, 28 Jul 2023 04:46:56 +0000
Message-ID: <245826.c1654998168@nixpkgs.nixlore.dev>
In-Reply-To: <245826@nixpkgs.nixlore.dev>
References: <245826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245826#issuecomment-1654998168
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coincidentally I've recently been looking into how we do codesigning. We are able to [sign with ad-hoc signatures](https://github.com/NixOS/nixpkgs/blob/35abc090402873ed73b2df539472d5a9648850fa/pkgs/os-specific/darwin/signing-utils/utils.sh#L19), but don't currently specify entitlements. There's a [certain subset of entitlements](https://developer.apple.com/documentation/technotes/tn3125-inside-code-signing-provisioning-profiles#Entitlements-on-macOS) that we can grant even with an ad-hoc signature that we currently don't have infrastructure to apply. I was able to successfully test that `--entitlements` does allow granting `com.apple.security.cs.allow-unsigned-executable-memory` with [this experiment](https://github.com/emilytrau/nixpkgs/commit/7fc35d20fe2ff75913ac828737d33acd0c39edd1). There's some room for nixpkgs to evolve there and I plan to work on it :)
