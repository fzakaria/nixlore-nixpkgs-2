From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild fails cross-build a flake
Date: Wed, 30 Mar 2022 23:57:35 +0000
Message-ID: <166499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166499
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`nixos-rebuild` does not work when when building a flake and the host and target systems are not the same.

The problem was originally posted by @chvp in https://github.com/NixOS/nixpkgs/issues/153981#issuecomment-1083128534.

### Steps To Reproduce

1. On a Darwin system run: `darwin# nixos-rebuild switch --flake ... --build-host linuxhost --target-host linuxhost --config ...`
2. Observe this error: `error: a 'x86_64-linux' with features {} is required to build '/nix/store/yq1xkqyhb6qh9z4j1bw7b9kdfb0qai2z-nixos-rebuild.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}`    

(@chvp, please correct the above if it's not what you are doing. I don't have a darwin system to test that.)

### Expected behavior
No error is produced as was the case before #153981.

### Additional context

Recently, `nixos-rebuild` [gained a feature](https://github.com/NixOS/nixpkgs/pull/153981) to reexecute a new version of itself, before building a flake system. This is the same thing that's being done for non-flake systems. The TODO comment requesting addition of the same thing for flakes [was added here](https://github.com/NixOS/nixpkgs/commit/22cc7ab78c3e45ebbb1ec66be6c5b9c7f47f780d#diff-4efef885a98a7c3dcdc7c4cb4fcaa10480fdc0da3627afaa8f5513edc068ab35R240).

One way of resolving the issue could be to disable reexecution if the host and target systems are different. However, I'm not sure whether it's a good thing to have different behavior between cross and native builds. I think that it's generally not possible to build a host version of `nixos-rebuild` to reexecute itself, because the flake being built for the target host might not have any configuration for the host system, just a configuration for the target. Maybe, I'm missing something. Any suggestions?

### Notify maintainers

@Profpatsch (@Enzime @Infinisil)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166499
