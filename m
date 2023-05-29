From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh: split headers to "dev" output
Date: Mon, 29 May 2023 11:49:52 +0000
Message-ID: <231356.c1567034315@nixpkgs.nixlore.dev>
In-Reply-To: <231356@nixpkgs.nixlore.dev>
References: <231356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231356#issuecomment-1567034315
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's a `libssh` limitation: it points `INTERFACE_INCLUDE_DIRECTORIES` to `.out`, not `.dev` input:

```
$ cat /nix/store/rziks5s118dcd2k3c5q8lzlvlgjy718k-libssh-0.10.5-dev/lib/cmake/libssh/libssh-config.cmake
...
# The installation prefix configured by this project.
set(_IMPORT_PREFIX "/nix/store/v7dd8q4mxkycfy7kr71zaiby62lbm1yk-libssh-0.10.5")

# Create imported target ssh
add_library(ssh SHARED IMPORTED)

set_target_properties(ssh PROPERTIES
  INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include"
)
```

Proposed a revert: https://github.com/NixOS/nixpkgs/pull/234788
