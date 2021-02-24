From: "cspollard" <cspollard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sherpa: fails on macOS
Date: Wed, 24 Feb 2021 17:06:23 +0000
Message-ID: <114259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114259
X-GitHub-Login: cspollard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ nix-shell --pure -p sherpa
`

fails on macOS Big Sur with the following output
```
<SNIP>
  CXX      libToolsOrg_la-MyStrStream.lo
  CXX      libToolsOrg_la-Return_Value.lo
  CXX      libToolsOrg_la-Shell_Tools.lo
  CXX      libToolsOrg_la-STL_Tools.lo
  CXX      libToolsOrg_la-RUsage.lo
  CXX      libToolsOrg_la-Getter_Function.lo
  CXX      libToolsOrg_la-My_MPI.lo
  CXX      libToolsOrg_la-Exception.lo
  CXX      libToolsOrg_la-Exception_Handler.lo
  CXX      libToolsOrg_la-My_File.lo
  CXX      libToolsOrg_la-File_IO_Base.lo
  CXX      libToolsOrg_la-Read_Write_Base.lo
  CXX      libToolsOrg_la-Data_Reader.lo
  CXX      libToolsOrg_la-Data_Writer.lo
  CXX      libToolsOrg_la-Run_Parameter.lo
Run_Parameter.C:37:15: error: use of undeclared identifier 'CTL_HW'
  int mib[2]={CTL_HW,HW_PHYSMEM};
              ^
Run_Parameter.C:37:22: error: use of undeclared identifier 'HW_PHYSMEM'
  int mib[2]={CTL_HW,HW_PHYSMEM};
                     ^
Run_Parameter.C:40:7: error: use of undeclared identifier 'sysctl'
  if (sysctl(mib,miblen,&pmem,&len,NULL,0)!=0) {
      ^
Run_Parameter.C:56:15: error: use of undeclared identifier 'CTL_HW'
  int mib[2]={CTL_HW,HW_AVAILCPU};
              ^
Run_Parameter.C:56:22: error: use of undeclared identifier 'HW_AVAILCPU'
  int mib[2]={CTL_HW,HW_AVAILCPU};
                     ^
Run_Parameter.C:59:7: error: use of undeclared identifier 'sysctl'
  if (sysctl(mib,miblen,&ncpu,&len,NULL,0)!=0) {
      ^
Run_Parameter.C:60:12: error: use of undeclared identifier 'HW_NCPU'
    mib[1]=HW_NCPU;
           ^
Run_Parameter.C:61:9: error: use of undeclared identifier 'sysctl'
    if (sysctl(mib,miblen,&ncpu,&len,NULL,0)!=0) {
        ^
8 errors generated.

```
Also, I believe the package `which` needs to be a dependency for Darwin systems.

`$ nix-shell --pure -p sherpa
`

Should be enough to reproduce the problem.

Strangely, the following seems to compile just fine, after downloading the source code of a recent version of Sherpa.
```
$ nix-shell --pure -p which gfortran sqlite lhapdf rivet

$ ./configure --disable-static --disable-dependency-tracking --prefix=/nix/store/kl00w0as67kff413vrs9jqpajdhfqzis-sherpa-2.2.10 --with-sqlite3=/nix/store/9jaz0p14pgdx2jrwiwhxmv72m86wzxbc-sqlite-3.34.1-dev --enable-hepmc2=/nix/store/qc31fci24sz0njni2ai7vqisq53jsc7v-hepmc-2.06.11 --enable-fastjet=/nix/store/wqiqqmly32jq0p90yjar5nbpb8vn96pd-fastjet-3.3.4 --enable-lhapdf=/nix/store/cfang6vm8x61xcqf4z6aag7ajja9x90h-lhapdf-6.3.0 --enable-rivet=/nix/store/rs78r2l53wr5jjc2hasxnbxisqd8fbz2-rivet-3.1.3

$ make

```
@veprbl I am tagging you, as I believe you were the last to touch the derivative.

By the way I am just starting to use nix but would be happy to help with some of the physics packages in the future as I learn a bit more. I appreciate your work maintaining these packages very much.

Here's my nix-info.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixpkgs-21.05pre272146.cad282477da"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114259
