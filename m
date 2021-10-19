From: "karnawhat" <karnawhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrapped clang binaries do not generate UUIDs
Date: Tue, 19 Oct 2021 02:02:02 +0000
Message-ID: <141838.c946303812@nixpkgs.nixlore.dev>
In-Reply-To: <141838@nixpkgs.nixlore.dev>
References: <141838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141838#issuecomment-946303812
X-GitHub-Login: karnawhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your help! I simply deleted the `libc-ldflags-before` inside the `shellHook` command. For completeness, this shell file worked for me,
```nix
# shell.nix
with import <nixpkgs> {};

let
  pprof = buildGoModule rec {
    pname = "pprof";
    version = "unstable-2021-09-30";

    src = fetchFromGitHub {
      owner = "google";
      repo = "pprof";
      rev = "7fe48b4c820be13151ae35ce5a5e3f54f1b53eef";
      sha256 = "05nr3igdigs1586qplwfm17hfw0v81jy745g6vayq7cbplljfjb1";
    };

    vendorSha256 = "0yl8y3m2ia3cwxhmg1km8358a0225khimv6hcvras8r2glm69h3f";

    meta = with lib; {
      description = "A tool for visualization and analysis of profiling data";
      homepage = "https://github.com/google/pprof";
      license = licenses.asl20;
      longDescription = ''
        pprof reads a collection of profiling samples in profile.proto format
        and generates reports to visualize and help analyze the data. It can
        generate both text and graphical reports (through the use of the dot
        visualization package).

        profile.proto is a protocol buffer that describes a set of callstacks
        and symbolization information. A common usage is to represent a set of
        sampled callstacks from statistical profiling. The format is described
        on the proto/profile.proto file. For details on protocol buffers, see
        https://developers.google.com/protocol-buffers

        Profiles can be read from a local file, or over http. Multiple profiles
        of the same type can be aggregated or compared.

        If the profile samples contain machine addresses, pprof can symbolize
        them through the use of the native binutils tools (addr2line and nm).

        This is not an official Google product.
      '';
    };
  };
in mkShell {
  name = "cpp_dev";
  buildInputs = [
    # cpu/memory profiling
    pprof
    gperftools
    llvmPackages_12.llvm # llvm-symbolizer
    llvmPackages_12.clang # to link core libs
  ];
  # Automate process of extracting correct paths to binaries. This approach
  # works despite the fact that there might be multiple different versions of
  # the pkg of interest, as each version has its own unique hash.
  shellHook = ''
    clang_dir=$(ls -l /nix/store/ | grep ${llvmPackages_12.clang.pname + "-" +
      llvmPackages_12.clang.version} | grep '^d' | awk '/ / {print $NF}')
    export PATH="/nix/store/$clang_dir/bin:$PATH"

    # HACK: Nix (intentionally) adds the `-no-uuid` flag to skip generation of
    # the load command LC_UUID from the final binary (for reproducible builds).
    # We re-enable the flag (by deleting the `libc-ldflags-before` file) in
    # order to properly symbolize our code (for debugging purposes).
    binutils_dir=$(ls -l /nix/store/ | grep ${stdenv.cc.bintools.pname + "-" +
      stdenv.cc.bintools.version} | grep '^d' | awk '/ / {print $NF}')
    if [ -e /nix/store/$binutils_dir/nix-support/libc-ldflags-before ]; then
      sudo rm /nix/store/$binutils_dir/nix-support/libc-ldflags-before
    fi;

    pprof_dir=$(ls -l /nix/store/ | grep ${pprof.pname + "-" + pprof.version} \
      | grep '^d' | awk '/ / {print $NF}')
    export PATH="/nix/store/$pprof_dir/bin:$PATH"
  '';
}
```The solution seems quite hacky, but I was getting errors when overriding the `postFixup` attribute. Please let me know if there is a better/preferred method.
