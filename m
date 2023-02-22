From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: separateDebugInfo = true
Date: Wed, 22 Feb 2023 12:54:27 +0000
Message-ID: <216864.c1439971179@nixpkgs.nixlore.dev>
In-Reply-To: <216864@nixpkgs.nixlore.dev>
References: <216864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216864#issuecomment-1439971179
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The closure size of the `root.out` output built with `separateDebugInfo = true` shrinks 7MB. Not sure about the optimization level. The shrink of the build may result from the change of optimization strategies. `RelWithDebInfo` is still a kind of "release" build anyway.

The reference could be made available either through a wrapper package, say, `root-debug`, or with user-side configuration using home-manager configuration or [nixseparatedebuginfod](https://github.com/symphorien/nixseparatedebuginfod) plus corresponding .rc settings. Users who just install the `root` package should experience no closure size increasing.

A ROOT developer answered in the above forum post that ROOT uses `gdb` to generate the stack trace. Maybe there's a way to make it show the line number in the stack trace.

Closure size comparison
```
nixpkgs_timeshift (94a5042) [$]
❯ nix path-info -s .?ref=origin/master#root
/nix/store/yscknw8l89m6xv46j4ff0mr7786fv22m-root-6.26.10	 445477272

nixpkgs_timeshift on  root-debug-info [$]
❯ nix path-info -S .?ref=origin/master#root
/nix/store/yscknw8l89m6xv46j4ff0mr7786fv22m-root-6.26.10	1623110720

nixpkgs_timeshift on  root-debug-info [$]
❯ nix path-info -s .#root
/nix/store/czl2bn94lbx01a1wamvyjgns0a90a7vc-root-6.26.10	 438673256

nixpkgs_timeshift on  root-debug-info [$]
❯ nix path-info -S .#root
/nix/store/czl2bn94lbx01a1wamvyjgns0a90a7vc-root-6.26.10	1616306704
```
