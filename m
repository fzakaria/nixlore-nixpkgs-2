From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snort3: init
Date: Thu, 16 May 2024 05:36:27 +0000
Message-ID: <171645.c2114071644@nixpkgs.nixlore.dev>
In-Reply-To: <171645@nixpkgs.nixlore.dev>
References: <171645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171645#issuecomment-2114071644
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @zzschmidc, why did you delete your fork? Does it still work?

I just tried to build it manually, based on your contribution. I can't get it working, but this might be due to my little knowledge of compilers and nixos.

  Configuration
```nix
# configuration.nix
{
  environment = let
    libdaq3 = pkgs.callPackage ./libdaq3.nix {};
  in {
    systemPackages = [ libdaq3 ];
  };
}
```
I also tried updating libdaq3 to the latest version, even though there are just a few changes, but I get the same error with this version.
```nix
# libdaq3.nix
# ...
let
  pname = "libdaq3";
  version = "v3.0.14";

  optionalDeps = [
    { enabled = withPcap; deps = [ libpcap ]; } # modules: pcap, bpf, dump
    { enabled = withNfq; deps = [ libmnl libnfnetlink libnetfilter_queue ]; } # modules: nfq
  ];
in
clangStdenv.mkDerivation {
  inherit pname version;

  src = fetchFromGitHub {
    owner = "snort3";
    repo = "libdaq";
    rev = version;
    sha256 = "Sp3cNy6doTR6Usq6x8mnG+U3zmDkclU+dSlX0+S8p3Y=";
  };

# ...
```
  Error Message
```
clang-16: error: no such file or directory: '/nix/store/a3zlvnswi1p8cg7i9w4lpnvaankc7dxx-gcc-12.3.0-lib/lib/../lib64/libstdc++.a'
make[2]: *** [Makefile:495: daqtest-static] Error 1
make[2]: Leaving directory '/build/source/example'
make[1]: *** [Makefile:567: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:453: all] Error 2
error: builder for '/nix/store/b0vvh6n02zn28q7a0a5ydj351mdxip0g-libdaq3-v3.0.14.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/ky9zdw3ghii0vakv6zhzpyww5wdlwj3j-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2w7yyjxlxwwwpg5ggrlkhkcgllh96zvc-nixos-system-nixos-23.11.5742.219951b495fc.drv' failed to build
```
