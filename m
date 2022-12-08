From: "PedroAntunes178" <PedroAntunes178@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail to build RISC-V GNU Compiler Toolchain in NixOS;
Date: Thu, 08 Dec 2022 23:55:37 +0000
Message-ID: <205069.c1343563235@nixpkgs.nixlore.dev>
In-Reply-To: <205069@nixpkgs.nixlore.dev>
References: <205069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205069#issuecomment-1343563235
X-GitHub-Login: PedroAntunes178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick reply and the solution.
It works on NixOS.

For future reference if someone stumbles into this issue:
- In configuration.nix I had to add `nix.settings.sandbox = "relaxed";`. This was explained in [the first link](https://zimbatm.com/notes/nix-packaging-the-heretic-way) @NickCao provided. However, there it is not explicit how to alter the sandbox value in the nix.conf. You can not alter nix.conf directly, since it is managed by the NixOS configuration file.
- To build the package, you have to enter the riscv-gnu-toolchain directory and execute `nix-shell -E 'with import <nixpkgs> { }; callPackage ./default.nix { }'` I did not find another way, but there probably is.

I would like to be able to import the package in configuration.nix and in a shell.nix (which imports all software needed to develop a project). I read that it can be done by cloning the nixpkgs repository, adding your package to your clone and passing your clone directory to the package's statement in the *nix.
Is there a better way to do it?
For example, could I just pass an `import /path/to/package`?

Also, is the git issue a Nix problem or a repository compatibility problem?

Please correct me if I made a wrong statement, and once again thank you for your help.
I think this issue could be closed.
