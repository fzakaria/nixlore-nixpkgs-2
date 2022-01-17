From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] binutils: 2.35.1 -> 2.38
Date: Mon, 17 Jan 2022 01:57:41 +0000
Message-ID: <134917.c1014067920@nixpkgs.nixlore.dev>
In-Reply-To: <134917@nixpkgs.nixlore.dev>
References: <134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134917#issuecomment-1014067920
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~As an extra data-point, I just found this PR because I would need `binutils 2.36` or later to get [Rust (`v0`) demangling](https://github.com/rust-lang/rust/issues/60705) support in e.g. `perf`.~~

~~Seems like this could take a while, so I'll probably try to find a low-rebuild-overhead local workaround, instead, if I can.~~

**EDIT**: turns out I missed something, `libbfd`'s demangling support comes from `libiberty` (and that's built not from `binutils`' vendored copy, but from the original in GCC).
And it's `libiberty-10.2.0` that's too old, the new code is in GCC 11.

 This is what I ended up with for now (sorry for the noise)
```nix
let libiberty = pkgs.libiberty.overrideAttrs (_: rec {
    version = "11.2.0";
    src = fetchurl {
        url = "mirror://gcc/releases/gcc-${version}/gcc-${version}.tar.xz";
        sha256 = "sha256-0I7cU2tUw3KhAQ/2YZ3SdMDxYDqkkhK6IPeqLNo2+os=";
    };
});
libbfd = pkgs.libbfd.override {
    inherit libiberty;
};
libopcodes = pkgs.libopcodes.override {
    inherit libiberty libbfd;
};
in pkgs.linuxPackages_latest.perf.override {
    inherit libiberty libbfd libopcodes;
}
```
