From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davix: `davix_copy.so` missing
Date: Tue, 05 Oct 2021 10:01:59 +0000
Message-ID: <140590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140590
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`davix_copy.so`

### Steps To Reproduce
Steps to reproduce the behavior:
1.  Build the following Nix expression:
```Nix
{ stdenv
, lib
, fetchFromGitHub
, cmake
, pkg-config
, glib
, gtest
, json_c
, openldap
, libssh2
  # CERN-specific build inputs
# , lcg-dm
# , srm-ifce
# , rfio
# , dcap
# , gridftp
, davix
# , xrootd
  # Plugin switches
, enableLfc ? false
, enableSftp ? false
, enableSrm ? false
, enableRfio ? false
, enableDcap ? false
, enableFile ? false
, enableGridftp ? false
, enableHttp ? true
, enableXrootd ? false
, enableMock ? false
}:
let
  pname = "gfal2";
  version = "2.16.4";
in stdenv.mkDerivation {
  inherit pname version;

  src = fetchFromGitHub {
    owner = "cern-fts";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-A/KNY8qvD+eAa4GWVoyKGn/ItUoyuOG2Ut6OOtQO2Y4=";
  };

  buildInputs = [
    glib
    gtest
    json_c
    openldap
  ] # ++ lib.optional enableLfc lcg-dm
    ++ lib.optional enableSftp libssh2
    # ++ lib.optional enableSrm srm-ifce
    # ++ lib.optional enableRfio rfio
    # ++ lib.optional enableDcap dcap
    # ++ lib.optional enableGridftp gridftp
    ++ lib.optional enableHttp davix
    # ++ lib.optional enableXrootd xrootd
  ;

  nativeBuildInputs = [ cmake pkg-config ];

  cmakeFlags = [
    # "-Wno-dev"
    "-DGTEST_INCLUDE_DIR=${gtest.dev}/include"
  ] ++ lib.optional (!enableLfc) "-DPLUGIN_LFC=FALSE"
  ++ lib.optional (!enableSftp) "-DPLUGIN_SFTP=FALSE"
  ++ lib.optional (!enableSrm) "-DPLUGIN_SRM=FALSE"
  ++ lib.optional (!enableRfio) "-DPLUGIN_RFIO=FALSE"
  ++ lib.optional (!enableDcap) "-DPLUGIN_DCAP=FALSE"
  ++ lib.optional (!enableFile) "-DPLUGIN_FILE=FALSE"
  ++ lib.optional (!enableGridftp) "-DPLUGIN_GRIDFTP=FALSE"
  ++ lib.optionals (!enableHttp) [ "-DPLUGIN_HTTP=FALSE" "-DDAVIX_INCLUDE_DIR=${davix}/include" ]
  ++ lib.optional (!enableXrootd) "-DPLUGIN_XROOTD=FALSE"
  ++ lib.optional (enableMock) "-DPLUGIN_MOCK=TRUE";

  meta = with lib; {
    description = "Multi-protocol data management library by CERN";
    longDescription = ''
      GFAL (Grid File Access Library )
      is a C library providing an abstraction layer of
      the grid storage system complexity.
      The complexity of the grid is hidden from the client side
      behind a simple common POSIX API.
    '';
    homepage = "https://github.com/cern-fts/gfal2";
    license = licenses.asl20;
    platforms = platforms.all;
    maintainers = with maintainers; [ ShamrockLee ];
  };
}
```
2.  See error as davix_copy isn't not found

### Expected behavior
Shared library davix_copy (or related symlinks) is in `$out` as the Debian package does.

https://packages.debian.org/bullseye/amd64/libdavix0v5/filelist

### Screenshots

### Additional context
Add any other context about the problem here.

### Notify maintainers

@adev

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.67, NixOS, 21.05.20210922.83413f4 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: davix
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140590
