From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: separateDebugInfo = true
Date: Fri, 17 Feb 2023 22:20:41 +0000
Message-ID: <216864.c1435341664@nixpkgs.nixlore.dev>
In-Reply-To: <216864@nixpkgs.nixlore.dev>
References: <216864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216864#issuecomment-1435341664
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package size and the closure size grow smaller, which is somewhat strange.

```
nixpkgs_timeshift on  root-debug-info [$] took 4s
❯ nix path-info -S .#root
/nix/store/ddvxws306q93i377l1s77hfy59hxnj6z-root-6.26.10	1616296880

nixpkgs_timeshift on  root-debug-info [$]
❯ nix path-info -S .?ref=origin/master#root
/nix/store/yscknw8l89m6xv46j4ff0mr7786fv22m-root-6.26.10	1623110720

nixpkgs_timeshift on  root-debug-info [$]
❯ nix path-info -s .#root
/nix/store/ddvxws306q93i377l1s77hfy59hxnj6z-root-6.26.10	 438663432

nixpkgs_timeshift on  root-debug-info [$]
❯ nix path-info -s .?ref=origin/master#root
/nix/store/yscknw8l89m6xv46j4ff0mr7786fv22m-root-6.26.10	 445477272
```

Update: Just compared the outputs with Meld, and the files are all there, plus two new files:
*   /nix/store/ddvxws306q93i377l1s77hfy59hxnj6z-root-6.26.10/lib/libCore.so-gdb.py
*   /nix/store/ddvxws306q93i377l1s77hfy59hxnj6z-root-6.26.10/lib/libRooFitCore.so-gdb.py
