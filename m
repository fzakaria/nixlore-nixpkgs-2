From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.qiskit: 0.26.2 -> 0.32.0
Date: Sun, 14 Nov 2021 07:29:55 +0000
Message-ID: <145580.c968237442@nixpkgs.nixlore.dev>
In-Reply-To: <145580@nixpkgs.nixlore.dev>
References: <145580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145580#issuecomment-968237442
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with:
```
nix shell --expr "((builtins.getFlake "github:drewrisinger/nixpkgs/dr-pr-qiskit-bump").legacyPackages.x86_64-linux.python38.withPackages (ps: with ps; [  qiskit])).override (args: {ignoreCollisions=true;})" --impure --command python -c 'import qiskit; print(qiskit.version.VERSION)'
```
and python39
