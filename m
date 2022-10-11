From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ocamlPackages.ppxlib: 0.24.0 -> 0.28.0
Date: Tue, 11 Oct 2022 23:42:47 +0000
Message-ID: <195515.c1275407064@nixpkgs.nixlore.dev>
In-Reply-To: <195515@nixpkgs.nixlore.dev>
References: <195515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195515#issuecomment-1275407064
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl What is a good way of fixing the `ppxlib` dependence version at 0.24.0 for packages that does not work with the new 0.28.0 version yet? For instance, `bisect_ppx`. An override in the `callPackage` call is ok? Something like the following in `pkgs/top-level/ocaml-packages.nix`:
```nix
    bisect_ppx = callPackage ../development/ocaml-modules/bisect_ppx {
      ppxlib = ppxlib.override { version = "0.24.0"; }; # remove this override when a newer ppxlib is supported
    };
```

EDIT: This work around seems not appropriate due to incompatibilities with other libraries being compiled with the new `ppxlib` version.
But there is a [PR](https://github.com/aantron/bisect_ppx/pull/400) in `bisect_ppx` upstream that fixes the compatibility with `ppxlib-0.26`.
