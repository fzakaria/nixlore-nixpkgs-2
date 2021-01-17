From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ns-3: Fix hash for 3.33
Date: Sun, 17 Jan 2021 11:59:21 +0000
Message-ID: <109547.c761800367@nixpkgs.nixlore.dev>
In-Reply-To: <109547@nixpkgs.nixlore.dev>
References: <109547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109547#issuecomment-761800367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 109547` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ns-3

There are several binaries in the output which are not linked correct:
```
ls results/ns-3/bin/
ns3.33-bench-packets-debug               ns3.33-bench-simulator-debug             ns3.33-print-introspected-doxygen-debug

results/ns-3/bin/ns3.33-print-introspected-doxygen-debug
dyld: Library not loaded: /private/tmp/nix-build-ns-3-33.drv-0/source/build/lib/libns3.33-point-to-point-layout-debug.dylib
  Referenced from: /Users/user/.cache/nixpkgs-review/pr-109547/results/ns-3/bin/ns3.33-print-introspected-doxygen-debug
  Reason: image not found
Abort trap: 6
```
