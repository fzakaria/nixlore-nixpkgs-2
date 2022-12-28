From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minizip2 -> minizip-ng: 2.10.6 -> 3.0.7
Date: Wed, 28 Dec 2022 00:05:48 +0000
Message-ID: <205689.c1366270421@nixpkgs.nixlore.dev>
In-Reply-To: <205689@nixpkgs.nixlore.dev>
References: <205689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205689#issuecomment-1366270421
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` happy, macos 10.15 & nixos x86_64, though `pkgsStatic.minizip2` and `pkgsCross.aarch64-multiplatform.minizip2` look like they used to build and neither seem to for `minizip-ng`.  Partly my fault for adding the test-enablement. Possibly we should omit the test-related cmake flags if the tests are disabled, and disable the tests for static builds?

(can use the `finalAttrs` mechanism to discover the "final" decision as to whether tests are enabled or not, should save repeated logic?)
