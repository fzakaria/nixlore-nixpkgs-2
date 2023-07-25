From: "svniemeijer" <svniemeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: invalid opcode in libtiledb.so.2.8
Date: Tue, 25 Jul 2023 14:57:50 +0000
Message-ID: <245400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245400
X-GitHub-Login: svniemeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The latest libtiledb package for x86_64-linux results in an 'Illegal instruction (core dumped)'

### Steps To Reproduce
Steps to reproduce the behavior:
1. `$ nix profile install nixpkgs#gdal`
2. `$ gdalinfo`
`Illegal instruction (core dumped)`
3. check journalctl for systemd-coredump logs:
```
kernel: traps: gdalinfo[63358] trap invalid opcode ip:7f213227500f sp:7fff55931fd0 error:0 in libtiledb.so.2.8[7f2132225000+4ea000]
systemd[1]: Started Process Core Dump (PID 63360/UID 0).
systemd-coredump[63361]: [🡕] Process 63358 (gdalinfo) of user 1005 dumped core.
                                                            
                                                            Module libquadmath.so.0 without build-id.
                                                            Module libgflags.so.2.2 without build-id.
                                                            Module libplds4.so without build-id.
                                                            Module libnssutil3.so without build-id.
                                                            Module libnuma.so.1 without build-id.
                                                            Module libgomp.so.1 without build-id.
                                                            Module libgfortran.so.5 without build-id.
                                                            Module libkeyutils.so.1 without build-id.
                                                            Module libkrb5support.so.0 without build-id.
                                                            Module libcom_err.so.3 without build-id.
                                                            Module libk5crypto.so.3 without build-id.
                                                            Module libkrb5.so.3 without build-id.
                                                            Module libunistring.so.5 without build-id.
                                                            Module libsnappy.so.1 without build-id.
                                                            Module libtirpc.so.3 without build-id.
                                                            Module libgeos.so.3.11.2 without build-id.
                                                            Module libre2.so.10 without build-id.
                                                            Module libutf8proc.so.2 without build-id.
                                                            Module libaws-c-common.so.1 without build-id.
                                                            Module libaws-checksums.so.1.0.0 without build-id.
                                                            Module libaws-c-sdkutils.so.1.0.0 without build-id.
                                                            Module libaws-c-cal.so.1.0.0 without build-id.
                                                            Module libaws-c-compression.so.1.0.0 without build-id.
                                                            Module libs2n.so.1 without build-id.
                                                            Module libaws-c-io.so.1.0.0 without build-id.
                                                            Module libaws-c-http.so.1.0.0 without build-id.
                                                            Module libaws-c-auth.so.1.0.0 without build-id.
                                                            Module libaws-c-s3.so.0unstable without build-id.
                                                            Module libaws-c-event-stream.so.1.0.0 without build-id.
                                                            Module libaws-c-mqtt.so.1.0.0 without build-id.
                                                            Module libaws-crt-cpp.so without build-id.
                                                            Module libaws-cpp-sdk-core.so without build-id.
                                                            Module libaws-cpp-sdk-s3.so without build-id.
                                                            Module libaws-cpp-sdk-sts.so without build-id.
                                                            Module libaws-cpp-sdk-cognito-identity.so without build-id.
                                                            Module libaws-cpp-sdk-identity-management.so without build-id.
                                                            Module libaws-cpp-sdk-transfer.so without build-id.
                                                            Module libaws-cpp-sdk-config.so without build-id.
                                                            Module libglog.so.1 without build-id.
                                                            Module libcrc32c.so.1 without build-id.
                                                            Module libabsl_log_severity.so.2206.0.0 without build-id.
                                                            Module libabsl_raw_logging_internal.so.2206.0.0 without build-id.
                                                            Module libabsl_throw_delegate.so.2206.0.0 without build-id.
                                                            Module libabsl_bad_optional_access.so.2206.0.0 without build-id.
                                                            Module libabsl_spinlock_wait.so.2206.0.0 without build-id.
                                                            Module libabsl_base.so.2206.0.0 without build-id.
                                                            Module libabsl_bad_variant_access.so.2206.0.0 without build-id.
                                                            Module libabsl_time_zone.so.2206.0.0 without build-id.
                                                            Module libabsl_civil_time.so.2206.0.0 without build-id.
                                                            Module libabsl_int128.so.2206.0.0 without build-id.
                                                            Module libabsl_strings_internal.so.2206.0.0 without build-id.
                                                            Module libabsl_strings.so.2206.0.0 without build-id.
                                                            Module libabsl_time.so.2206.0.0 without build-id.
                                                            Module libgoogle_cloud_cpp_common.so.2 without build-id.
                                                            Module libgoogle_cloud_cpp_rest_internal.so.2 without build-id.
                                                            Module libabsl_str_format_internal.so.2206.0.0 without build-id.
                                                            Module libgoogle_cloud_cpp_storage.so.2 without build-id.
                                                            Module libfreexl.so.1 without build-id.
                                                            Module librttopo.so.1 without build-id.
                                                            Module libminizip.so.1 without build-id.
                                                            Module libbrotlicommon.so.1 without build-id.
                                                            Module libIexMath-2_5.so.25 without build-id.
                                                            Module libIlmThread-2_5.so.25 without build-id.
                                                            Module libImath-2_5.so.25 without build-id.
                                                            Module libfmt.so.9 without build-id.
                                                            Module libspdlog.so.1.11 without build-id.
                                                            Module libsharpyuv.so.0 without build-id.
                                                            Module libbz2.so.1 without build-id.
                                                            Module libzip.so.5 without build-id.
                                                            Module libhdf5_hl.so.310 without build-id.
                                                            Module libnspr4.so without build-id.
                                                            Module libplc4.so without build-id.
                                                            Module libnss3.so without build-id.
                                                            Module libsmime3.so without build-id.
                                                            Module liblcms2.so.2 without build-id.
                                                            Module libfontconfig.so.1 without build-id.
                                                            Module libfreetype.so.6 without build-id.
                                                            Module libbrotlienc.so.1 without build-id.
                                                            Module libdav1d.so.6 without build-id.
                                                            Module librav1e.so.0 without build-id.
                                                            Module libx265.so.199 without build-id.
                                                            Module libde265.so.0 without build-id.
                                                            Module libvmaf.so.1 without build-id.
                                                            Module libaom.so.3 without build-id.
                                                            Module libsuperlu.so.5 without build-id.
                                                            Module liblapack.so.3 without build-id.
                                                            Module libblas.so.3 without build-id.
                                                            Module libbrotlidec.so.1 without build-id.
                                                            Module libgssapi_krb5.so.2 without build-id.
                                                            Module libssh2.so.1 without build-id.
                                                            Module libidn2.so.0 without build-id.
                                                            Module libnghttp2.so.14 without build-id.
                                                            Module libzstd.so.1 without build-id.
                                                            Module libarrow.so.1200 without build-id.
                                                            Module libarrow_acero.so.1200 without build-id.
                                                            Module libparquet.so.1200 without build-id.
                                                            Module libmfhdf.so.4 without build-id.
                                                            Module libhdf.so.4 without build-id.
                                                            Module libjson-c.so.5 without build-id.
                                                            Module libproj.so.25 without build-id.
                                                            Module libgeos_c.so.1 without build-id.
                                                            Module libexpat.so.1 without build-id.
                                                            Module libarrow_dataset.so.1200 without build-id.
                                                            Module libmariadb.so.3 without build-id.
                                                            Module libspatialite.so.7 without build-id.
                                                            Module libpcre2-8.so.0 without build-id.
                                                            Module libjxl_threads.so.0.8 without build-id.
                                                            Module libjxl.so.0.8 without build-id.
                                                            Module libIex-2_5.so.25 without build-id.
                                                            Module libHalf-2_5.so.25 without build-id.
                                                            Module libIlmImfUtil-2_5.so.26 without build-id.
                                                            Module libIlmImf-2_5.so.26 without build-id.
                                                            Module libtiledb.so.2.8 without build-id.
                                                            Module libopenjp2.so.7 without build-id.
                                                            Module libwebp.so.7 without build-id.
                                                            Module libhdf5.so.310 without build-id.
                                                            Module libcfitsio.so.10 without build-id.
                                                            Module libnetcdf.so.19 without build-id.
                                                            Module libgif.so.7 without build-id.
                                                            Module libpoppler.so.130 without build-id.
                                                            Module libbrunslidec-c.so without build-id.
                                                            Module libbrunslienc-c.so without build-id.
                                                            Module libLerc.so.4 without build-id.
                                                            Module libpng16.so.16 without build-id.
                                                            Module libheif.so.1 without build-id.
                                                            Module libgeotiff.so.5 without build-id.
                                                            Module libtiff.so.6 without build-id.
                                                            Module libjpeg.so.62 without build-id.
                                                            Module libxerces-c-3.2.so without build-id.
                                                            Module libqhull_r.so.8.0 without build-id.
                                                            Module libarmadillo.so.12 without build-id.
                                                            Module libblosc.so.1 without build-id.
                                                            Module liblz4.so.1 without build-id.
                                                            Module libdeflate.so.0 without build-id.
                                                            Module liblzma.so.5 without build-id.
                                                            Module libcryptopp.so.8 without build-id.
                                                            Module libxml2.so.2 without build-id.
                                                            Module libz.so.1 without build-id.
                                                            Module libgcc_s.so.1 without build-id.
                                                            Module libstdc++.so.6 without build-id.
                                                            Module libgdal.so.33 without build-id.
                                                            Module gdalinfo without build-id.
                                                            Stack trace of thread 63358:
                                                            #0  0x00007f213227500f _GLOBAL__sub_I_heap_profiler.cc (libtiledb.so.2.8 + 0x7500f)
                                                            #1  0x00007f213730cfae call_init (ld-linux-x86-64.so.2 + 0x4fae)
                                                            #2  0x00007f213730d09c _dl_init (ld-linux-x86-64.so.2 + 0x509c)
                                                            #3  0x00007f2137322a70 _dl_start_user (ld-linux-x86-64.so.2 + 0x1aa70)
                                                            ELF object binary architecture: AMD x86-64
```
### Expected behavior
No crash.

### Additional context
```
$ cat /proc/cpuinfo 
processor	: 0
vendor_id	: GenuineIntel
cpu family	: 6
model		: 85
model name	: Intel(R) Xeon(R) Gold 6278C CPU @ 2.60GHz
stepping	: 7
microcode	: 0x1
cpu MHz		: 2600.000
cache size	: 36608 KB
physical id	: 0
siblings	: 2
core id		: 0
cpu cores	: 1
apicid		: 0
initial apicid	: 0
fpu		: yes
fpu_exception	: yes
cpuid level	: 13
wp		: yes
flags		: fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush mmx fxsr sse sse2 ss ht syscall nx pdpe1gb rdtscp lm constant_tsc rep_good nopl xtopology nonstop_tsc cpuid tsc_known_freq pni pclmulqdq ssse3 cx16 pcid sse4_1 sse4_2 x2apic movbe popcnt tsc_deadline_timer aes f16c rdrand hypervisor lahf_lm abm 3dnowprefetch invpcid_single ssbd ibrs ibpb stibp ibrs_enhanced fsgsbase tsc_adjust bmi1 hle smep bmi2 erms invpcid rtm rdseed adx smap clflushopt clwb arat md_clear flush_l1d arch_capabilities
bugs		: spectre_v1 spectre_v2 spec_store_bypass swapgs taa itlb_multihit mmio_stale_data retbleed eibrs_pbrsb
bogomips	: 5200.00
clflush size	: 64
cache_alignment	: 64
address sizes	: 42 bits physical, 48 bits virtual
power management:

processor	: 1
vendor_id	: GenuineIntel
cpu family	: 6
model		: 85
model name	: Intel(R) Xeon(R) Gold 6278C CPU @ 2.60GHz
stepping	: 7
microcode	: 0x1
cpu MHz		: 2600.000
cache size	: 36608 KB
physical id	: 0
siblings	: 2
core id		: 0
cpu cores	: 1
apicid		: 1
initial apicid	: 1
fpu		: yes
fpu_exception	: yes
cpuid level	: 13
wp		: yes
flags		: fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush mmx fxsr sse sse2 ss ht syscall nx pdpe1gb rdtscp lm constant_tsc rep_good nopl xtopology nonstop_tsc cpuid tsc_known_freq pni pclmulqdq ssse3 cx16 pcid sse4_1 sse4_2 x2apic movbe popcnt tsc_deadline_timer aes f16c rdrand hypervisor lahf_lm abm 3dnowprefetch invpcid_single ssbd ibrs ibpb stibp ibrs_enhanced fsgsbase tsc_adjust bmi1 hle smep bmi2 erms invpcid rtm rdseed adx smap clflushopt clwb arat md_clear flush_l1d arch_capabilities
bugs		: spectre_v1 spectre_v2 spec_store_bypass swapgs taa itlb_multihit mmio_stale_data retbleed eibrs_pbrsb
bogomips	: 5200.00
clflush size	: 64
cache_alignment	: 64
address sizes	: 42 bits physical, 48 bits virtual
power management:
```
### Notify maintainers
@rakesh4g

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ $ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.39, NixOS, 23.05 (Stoat), 23.05.2209.ac1acba43b2`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(sander): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `not found`
```
```
$ nix registry list
global flake:agda github:agda/agda
global flake:arion github:hercules-ci/arion
global flake:blender-bin github:edolstra/nix-warez?dir=blender
global flake:cachix github:cachix/cachix
global flake:composable github:ComposableFi/composable
global flake:dreampkgs github:nix-community/dreampkgs
global flake:dwarffs github:edolstra/dwarffs
global flake:emacs-overlay github:nix-community/emacs-overlay
global flake:fenix github:nix-community/fenix
global flake:flake-parts github:hercules-ci/flake-parts
global flake:flake-utils github:numtide/flake-utils
global flake:gemini github:nix-community/flake-gemini
global flake:hercules-ci-effects github:hercules-ci/hercules-ci-effects
global flake:hercules-ci-agent github:hercules-ci/hercules-ci-agent
global flake:home-manager github:nix-community/home-manager
global flake:hydra github:NixOS/hydra
global flake:mach-nix github:DavHau/mach-nix
global flake:nimble github:nix-community/flake-nimble
global flake:nix github:NixOS/nix
global flake:nix-darwin github:LnL7/nix-darwin
global flake:nixops github:NixOS/nixops
global flake:nixos-hardware github:NixOS/nixos-hardware
global flake:nixos-homepage github:NixOS/nixos-homepage
global flake:nixos-search github:NixOS/nixos-search
global flake:nur github:nix-community/NUR
global flake:nixpkgs github:NixOS/nixpkgs/nixpkgs-unstable
global flake:templates github:NixOS/templates
global flake:patchelf github:NixOS/patchelf
global flake:poetry2nix github:nix-community/poetry2nix
global flake:nix-serve github:edolstra/nix-serve
global flake:nickel github:tweag/nickel
global flake:bundlers github:NixOS/bundlers
global flake:pridefetch github:SpyHoodle/pridefetch
global flake:systems github:nix-systems/default
global flake:helix github:helix-editor/helix
global flake:sops-nix github:Mic92/sops-nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245400
