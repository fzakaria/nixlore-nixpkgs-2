From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miranda: init at 2.066
Date: Sat, 10 Oct 2020 17:58:37 +0000
Message-ID: <100085.c706588049@nixpkgs.nixlore.dev>
In-Reply-To: <100085@nixpkgs.nixlore.dev>
References: <100085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100085#issuecomment-706588049
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://github.com/jtojnar/miranda/blob/daf8abb8f30ec1cca21698e3fc355578b9f7c571/data.c#L578-L580, the `.x` file contains:

|     Field      |   Size  |    Comment     |
|----------------|---------|----------------|
| word size      | 1       |                |
| format version | 1       | currently 83   |
| file name      | varying | NUL-terminated |
| mtime          | 4       |                |
| …              | …       | …              |

Sizes are in bytes, numeric fields seem to use little-endian here.

From diffoscope output, we can see that it is the mtime of the `.m` modules, which is another source of non-determinism. For example `stdenv.x` has `mtime` field = `00b2f35d`16,LE = `1576251904`10 = `Fri Dec 13 15:45:04 2019`, which matches the mtime of `stdenv.m` file.

When pointing `src` to a directory (either locally extracted or one produced by `fetchzip`) the data will be taken from Nix store, where all files have `Jan  1  1970` (UNIX time `1`) for `mtime`. When unpacking the tarball in `unpackPhase`, the original `mtime` will remain and end up in the `.x` file.

I would expect the reason `mira` tries to re-generate the `.x` files at runtime is because once the `.m` files end up in the Nix store, they will have `1` for mtime and `mira` will detect a mismatch between the `.x` files and try to regenerate them.
