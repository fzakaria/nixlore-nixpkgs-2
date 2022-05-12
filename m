From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix `nixosTests.nixops`
Date: Thu, 12 May 2022 13:02:02 +0000
Message-ID: <171528.c1124965647@nixpkgs.nixlore.dev>
In-Reply-To: <171528@nixpkgs.nixlore.dev>
References: <171528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171528#issuecomment-1124965647
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not seem to be the correct solution.
On master, the error has changed to

```
deployer # error: the string '22.05' is not allowed to refer to a store path (such as '/nix/store/1i5y55x4b4m9qkx5dqbmr1r6bvrqbanw-multiple-outputs.sh')
deployer # 
deployer #        at /nix/store/wi424c8mjk3qd95gyrx0sflpmvvyifq3-nixos-22.05pre-git/nixos/lib/strings.nix:562:26:
deployer # 
deployer #           561|   */
deployer #           562|   versionOlder = v1: v2: compareVersions v2 v1 == 1;
deployer #              |                          ^
deployer #           563|
deployer # 
deployer #        … while evaluating 'versionOlder'
deployer #
```

It seems to be a wider problem.
