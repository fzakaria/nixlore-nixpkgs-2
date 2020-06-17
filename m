From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] GZDoom 4.3.3 -> 4.4.2
Date: Wed, 17 Jun 2020 21:43:21 +0000
Message-ID: <90690.r432798235@nixpkgs.nixlore.dev>
In-Reply-To: <90690@nixpkgs.nixlore.dev>
References: <90690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90690#pullrequestreview-432798235
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, welcome! Thanks for contributing! There are a couple problems with your PR, however:

* Sorry, update what to 4.4.2? ;)

    Please change your commit message to follow our contributing guidelines (located [here](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)): `gzdoom: 4.3.3 -> 4.4.2`.

* Additionally, how did you get that sha256? I get a hash mismatch:

    ```
    hash mismatch in fixed-output derivation '/nix/store/b7pajg3z67jnsqj5656cclv154ninxjr-source':
      wanted: sha256:0x06069ywl3mndspyi4pq91myivpf3jkclwagbcvcd48zapfkvfh
      got:    sha256:1xkkmbsdv64wyb9r2fv5mwyqw0bjryk528jghdrh47pndmjs9a38
    cannot build derivation '/nix/store/sfr086iqh5kczy7lsxrnr7fb4nyk0yg8-gzdoom-4.4.2.drv': 1 dependencies couldn't be built
    cannot build derivation '/nix/store/a2szlx675q1669ppd9fgil20j0yxfli3-env.drv': 1 dependencies couldn't be built
    [0 built (1 failed), 7 copied (145.8 MiB), 115.0 MiB DL]
    error: build of '/nix/store/a2szlx675q1669ppd9fgil20j0yxfli3-env.drv' failed
    https://github.com/NixOS/nixpkgs/pull/90690
    1 package failed to build:
    gzdoom
    ```

---

And to answer your question on how to build this yourself:

1. `cd /path/to/your/nixpkgs/checkout`
2. Make your changes
3. `nix-build -A gzdoom` to verify that the gzdoom attr still builds after your change

This will create a `result` symlink to the built store path, where you can then run the binary from `result/bin/binary`.
