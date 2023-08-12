From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Sat, 12 Aug 2023 05:22:53 +0000
Message-ID: <179136.c1675710218@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-1675710218
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> $ nix-repl '<nixpkgs>'
> > :b (callPackage ./default.nix {}).passthru.fetch-deps
> ```
This doesn't work, because `nix-repl` is not a command that exists, only `nix repl` does. Beyond this, even if I correct the command:
```bash
$ nix repl
nix-repl> :l <nixpkgs>
nix-repl> :b (callPackage ./default.nix {}).passthru.fetch-deps
```
This still has the same issue where `nugetDeps` needs to be defined .... to generate the file to put into `nugetDeps` :facepalm:

(And no, not even the `nugetDeps = builtins.toFile "test" "{...}: []";` hack mentioned above works.)
