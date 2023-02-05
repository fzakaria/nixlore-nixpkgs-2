From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Verible: compile on Linux and Darwin.
Date: Sun, 05 Feb 2023 19:50:07 +0000
Message-ID: <214797.c1418249216@nixpkgs.nixlore.dev>
In-Reply-To: <214797@nixpkgs.nixlore.dev>
References: <214797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214797#issuecomment-1418249216
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to compile on Darwin fails on Arm and x86.

The compiler fails to find the `#include <fstream>`, which is a standard c++ header.
I suspect maybe the bazel compiler set-up might not be working well on Darwin ?

  * aarch64-darwin: https://logs.nix.ci/?key=nixos/nixpkgs.214797&attempt_id=2d1b4b67-bf6d-4f44-ac0a-d027b0432198
  * x86_84-darwin: https://logs.nix.ci/?key=nixos/nixpkgs.214797&attempt_id=f79e9b0f-3c89-4b46-a412-dc8adcd2110f

Adding @aherrmann @ylecornec who are bazel on nix maintainers.
