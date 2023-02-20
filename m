From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: separateDebugInfo = true
Date: Mon, 20 Feb 2023 15:45:40 +0000
Message-ID: <216864.c1437221474@nixpkgs.nixlore.dev>
In-Reply-To: <216864@nixpkgs.nixlore.dev>
References: <216864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216864#issuecomment-1437221474
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The debug information occupies ~500MB when separated, but we get ~1.5GB size increasing when not splitted. The size of the ROOT derivation without the debug information is ~500MB.

The size increasing directly reflects on the closure size. It simply doubles (from 1.6GB to 3.1GB) after `dontStrip = true;`.

```
nixpkgs_timeshift on  root-debug-info [$!]
❯ nix path-info -s .#root
warning: Git tree '/run/media/root/data-btrfs/shamrock-shared/targets/Projects/NixOS/nixpkgs_timeshift' is dirty
/nix/store/gvmgba5jbaqk5fqdybwnl9cql4nnydih-root-6.26.10	1909723000

nixpkgs_timeshift on  root-debug-info [$!] took 3s
❯ nix path-info -S .#root
warning: Git tree '/run/media/root/data-btrfs/shamrock-shared/targets/Projects/NixOS/nixpkgs_timeshift' is dirty
/nix/store/gvmgba5jbaqk5fqdybwnl9cql4nnydih-root-6.26.10	3132206512

nixpkgs_timeshift on  root-debug-info [$!] took 2s
❯ nix path-info -s .?ref=origin/master#root
/nix/store/yscknw8l89m6xv46j4ff0mr7786fv22m-root-6.26.10	 445477272

nixpkgs_timeshift on  root-debug-info [$!]
❯ nix path-info -S .?ref=origin/master#root
/nix/store/yscknw8l89m6xv46j4ff0mr7786fv22m-root-6.26.10	1623110720
```
