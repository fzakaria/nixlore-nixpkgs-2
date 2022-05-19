From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: increase max file descriptors on darwin by default
Date: Thu, 19 May 2022 18:00:06 +0000
Message-ID: <173657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173657
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`OSError: [Errno 24] Too many open files` in (presumably) many builds on darwin

https://hydra.nixos.org/build/177045387/log

example of a pr fixing such a issue https://github.com/NixOS/nixpkgs/pull/173219

adding the following on darwin fixes the issue
`ulimit -n 4096 `

however according to https://github.com/NixOS/nix/pull/5726 that should be done with launchd on darwin already so is that setting not always applied?

command to check
```nix build --impure --expr '(import <nixpkgs> {}).runCommand "hi" {} "ulimit -a > $out"```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173657
