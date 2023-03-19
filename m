From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.nix-daemon: refactor into mkRemoteBuilderDesc
Date: Sun, 19 Mar 2023 00:45:01 +0000
Message-ID: <189837.c1475051245@nixpkgs.nixlore.dev>
In-Reply-To: <189837@nixpkgs.nixlore.dev>
References: <189837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189837#issuecomment-1475051245
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I am almost there, I just can't apply the ".rendered" on a valid machine description,  e.g., `nix-build lib/tests/nix-daemon.nix --show-trace` fails with

```
       error: attribute 'sshUser' missing

       at /home/teto/nixpkgs3/nixos/modules/services/misc/remote-builder.nix:11:28:

           10|     (concatStringsSep " " ([
           11|         "${optionalString (machine.sshUser != null) "${machine.sshUser}@"}${machine.hostName}"
             |                            ^
           12|         (if machine.system != null then machine.system else if machine.systems != [ ] then concatStringsSep "," machine.systems else "-")
```
