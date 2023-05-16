From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] nixosTest: make modular
Date: Tue, 16 May 2023 09:34:15 +0000
Message-ID: <191540.c1549324888@nixpkgs.nixlore.dev>
In-Reply-To: <191540@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540#issuecomment-1549324888
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke kernel passthru tests:

```
$ nix-instantiate -A linux.passthru.tests --system x86_64-linux --show-trace
error: attempt to call something which is not a function but a set

       at /Users/atemu/Projects/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:217:11:

          216|       };
          217|     in [ (nixosTests.kernel-generic.testsForKernel overridableKernel) ] ++ kernelTests;
             |           ^
          218|   };
```
