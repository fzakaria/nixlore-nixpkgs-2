From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: native riscv64-linux: error: cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')
Date: Sat, 07 Dec 2024 16:19:53 +0000
Message-ID: <231537.c2525233103@nixpkgs.nixlore.dev>
In-Reply-To: <231537@nixpkgs.nixlore.dev>
References: <231537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231537#issuecomment-2525233103
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos evaluation seems broken due to a dependency on the `shellcheck-minimal` package.
https://github.com/NixOS/nixpkgs/blob/766f5d0f9ef0f903498a22837cbcabe25a46db2d/pkgs/build-support/trivial-builders/default.nix#L302
The `lib.meta.availableOn stdenv.buildPlatform shellcheck-minimal.compiler` evaluates to true, but evaluating `shellcheck-minimal.compiler` throws `cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')`.
Full evaluation error log: [error.log](https://github.com/user-attachments/files/18049121/error.log)

`builtins.tryEval` doesn't seem to work properly too:
```
nix-repl> builtins.tryEval pkgs.shellcheck-minimal
{
  success = true;
  value = «error: cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')»;
}
```
