From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cudaPackages.cudatoolkit: switch to autoPatchelf
Date: Tue, 21 Jun 2022 12:52:57 +0000
Message-ID: <178440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178440
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Rewrites `cudatoolkit` expression to use `autoPatchelf` instead of manually constructing and writing the `rpath`.
Using `autoPatchelf` ensures that we're at least not missing dependencies that upstream has marked as "needed".

This is a narrow-scoped part of https://github.com/NixOS/nixpkgs/pull/178439
For instance, this PR ensures "correctness" (amend missing rpaths) but increases the actual closure size.
The next PR should split the output to reduce closure sizes, while preserving "correctness"

###### Things done

- Built on platform(s)
  - [x] x86_64-linux

CC @NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178440
base-commit: cb6e97237b62222c3ffa64cec351335d3532002f
