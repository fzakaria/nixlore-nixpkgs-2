From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Julia: reinit at latest
Date: Tue, 15 Sep 2020 20:09:28 +0000
Message-ID: <98043.c692951742@nixpkgs.nixlore.dev>
In-Reply-To: <98043@nixpkgs.nixlore.dev>
References: <98043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98043#issuecomment-692951742
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I wouldn't lend high hopes in the work here. I'm getting weird "file not found" errors during build, when trying to use as many external deps as possible. I'm using [direnv](https://direnv.net/) and [lorri](https://github.com/target/lorri) and this `.envrc` and `shell.nix` put in where the tarball was extracted:

```sh
# .envrc
eval "$(lorri direnv)"
PATH=$PATH:$CMAKE_BIN
out=$PWD/nix-out
# for the "out command":
PATH=$PATH:$PWD/nix-out-cmd-bin
```

Where the file `$PWD/nix-out-cmd-bin/out` has:

```sh
#!/bin/sh
echo $out
```

And `shell.nix` has:

```nix
with import /home/doron/repos/nixpkgs {};

mkShell {
  inherit (julia) buildInputs nativeBuildInputs makeFlags;
  CMAKE_BIN="${cmake}/bin";
}
```

I'm launching `make` with `eval make ${makeFlags[@]}`. The persistent error is:

```
cat: /home/doron/downloads/julia-1.5.1/usr/manifest/suitesparse-wrapper: No such file or directory
WARNING: using mismatched version for :
  want
```

Trying building with their suitesparse or ours, and using their blas and lapack didn't help.
