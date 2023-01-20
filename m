From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with gcc 11
Date: Fri, 20 Jan 2023 22:37:08 +0000
Message-ID: <211776.c1399034559@nixpkgs.nixlore.dev>
In-Reply-To: <211776@nixpkgs.nixlore.dev>
References: <211776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211776#issuecomment-1399034559
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 build is still broken in the same way: <https://github.com/NixOS/nixpkgs/pull/211776/checks?check_run_id=10782064902>  (i've replicated this failure locally, as well)

looks like nheko's still building with gcc 9 for some reason: <https://logs.nix.ci/?key=nixos/nixpkgs.211776&attempt_id=316673cb-1cf3-4250-88c5-38f1924ae8a7>
```
-- The CXX compiler identification is GNU 9.5.0
-- The C compiler identification is GNU 9.5.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/1aaqc3ln9rb8nbbjrr8izwr3flb9aiql-gcc-wrapper-9.5.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/1aaqc3ln9rb8nbbjrr8izwr3flb9aiql-gcc-wrapper-9.5.0/bin/gcc - skipped
```
x86-64 shows an error too, about the new compiler flag being unrecognized. i assume that's because it's also using the old gcc, but haven't confirmed.

nheko doesn't actually use its `stdenv` argument for anything interesting. i'll bet overriding the `cmake` argument would be the path to get a newer gcc in there.
