From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlantis: 0.16.1 -> 0.19.2
Date: Tue, 12 Apr 2022 05:49:34 +0000
Message-ID: <167639.r938931647@nixpkgs.nixlore.dev>
In-Reply-To: <167639@nixpkgs.nixlore.dev>
References: <167639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167639#pullrequestreview-938931647
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
 % nix run https://github.com/bryanasdev000/nixpkgs/archive/refs/heads/atlantis0192.tar.gz#atlantis -- --help                                                                    /tmp wrk
Terraform Pull Request Automation

Usage:
  atlantis [command]

Available Commands:
  help        Help about any command
  server      Start the atlantis server
  testdrive   Start a guided tour of Atlantis
  version     Print the current Atlantis version

Flags:
  -h, --help   help for atlantis

Use "atlantis [command] --help" for more information about a command.
```

built and tried running the executable, with success.

0.19.2 is indeed the latest release available upstream.

Inspecting the build log, one can indeed see that the install check ran successfully:

```
% nix log /nix/store/4bpgx1m8qzrx65mlkzc0w7zx6whb4qsq-atlantis-0.19.2                                                                                                           /tmp wrk
...
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4bpgx1m8qzrx65mlkzc0w7zx6whb4qsq-atlantis-0.19.2
shrinking /nix/store/4bpgx1m8qzrx65mlkzc0w7zx6whb4qsq-atlantis-0.19.2/bin/atlantis
strip is /nix/store/j0lglxsmvrd3zyv9dlabffc0n0xnxbia-gcc-wrapper-10.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/4bpgx1m8qzrx65mlkzc0w7zx6whb4qsq-atlantis-0.19.2/bin 
patching script interpreter paths in /nix/store/4bpgx1m8qzrx65mlkzc0w7zx6whb4qsq-atlantis-0.19.2
checking for references to /tmp/nix-build-atlantis-0.19.2.drv-0/ in /nix/store/4bpgx1m8qzrx65mlkzc0w7zx6whb4qsq-atlantis-0.19.2...
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
(END)
```

Reviewed-by: jpotier <jpotier@users.noreply.github.com>
