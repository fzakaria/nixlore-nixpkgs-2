From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lowdown: 0.8.6 -> 0.9.0; nixUnstable: 2.4pre20210922 -> 2.4pre20211001
Date: Wed, 06 Oct 2021 14:22:40 +0000
Message-ID: <139234.c936329383@nixpkgs.nixlore.dev>
In-Reply-To: <139234@nixpkgs.nixlore.dev>
References: <139234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139234#issuecomment-936329383
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this `nixUnstable` update broke logging. Bad (current) state:

```
$ nix build -f nixos system --keep-going
error: 2 dependencies of derivation '/nix/store/z44b2jp0gjph3kbkpp2l0ma48qv42b46-nixos-system-nz-21.11pre-git.drv' failed to build
```

Note: it does not even tell what package broke.

Good (previous) state:

```
$ nix build -f nixos system --keep-going
[0/44 built, 0.0 MiB DL] downloading 'https://cache.nixos.org/realisations/sha256:c791ec99e2930b
error: builder for '/nix/store/kiznn0hh5fijxxrrrl34ay0kzlwjj14g-python3.9-argh-0.26.2.drv' failed with exit code 1;
       last 10 log lines:
...
```

Fixed by https://github.com/NixOS/nix/commit/c6718a9d95021476f0cca47b61479e4046090f4e
