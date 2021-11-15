From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Mon, 15 Nov 2021 11:01:58 +0000
Message-ID: <146058.c968779247@nixpkgs.nixlore.dev>
In-Reply-To: <146058@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#issuecomment-968779247
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restructured the directory hierarchy of the derivation's output. I also added some symlinks to keep it compatible to the structure created by the Intel SDK installer.
```shell
# tree -L 1 ./result
./result/
├── bin
├── buildenv.mk -> share/bin/buildenv.mk
├── environment -> share/bin/environment
├── include
├── lib
├── lib64 -> lib/
├── pkgconfig -> lib/pkgconfig/
├── sdk_libs
├── sgxsdk -> .
└── share

8 directories, 2 files
```
  tree -L 2 ./result
```shell
./result/
├── bin
│   ├── sgx_config_cpusvn
│   ├── sgx_edger8r
│   ├── sgx_encrypt
│   ├── sgx-gdb
│   ├── sgx_sign
│   └── x64
├── buildenv.mk -> share/bin/buildenv.mk
├── environment -> share/bin/environment
├── include
│   ├── ipp
│   ├── libcxx
│   ├── sgx_attributes.h
│   ├── sgx_capable.h
│   ├── sgx_cpuid.h
│   ├── sgx_dcap_tvl.edl
│   ├── sgx_dcap_tvl.h
│   ├── sgx_defs.h
│   ├── sgx_dh.h
│   ├── sgx_ecp_types.h
│   ├── sgx_edger8r.h
│   ├── sgx_eid.h
│   ├── sgx_enclave_common.h
│   ├── sgx_error.h
│   ├── sgx.h
│   ├── sgx_intrin.h
│   ├── sgx_key_exchange.h
│   ├── sgx_key.h
│   ├── sgx_lfence.h
│   ├── sgx_pce.h
│   ├── sgx_pcl_guid.h
│   ├── sgx_pthread.edl
│   ├── sgx_ql_lib_common.h
│   ├── sgx_ql_quote.h
│   ├── sgx_quote_3.h
│   ├── sgx_quote.h
│   ├── sgx_qve_header.h
│   ├── sgx_report.h
│   ├── sgx_rsrv_mem_mngr.h
│   ├── sgx_secure_align_api.h
│   ├── sgx_secure_align.h
│   ├── sgx_spinlock.h
│   ├── sgx_tcrypto.h
│   ├── sgx_thread.h
│   ├── sgx_tkey_exchange.edl
│   ├── sgx_tkey_exchange.h
│   ├── sgx_tprotected_fs.edl
│   ├── sgx_tprotected_fs.h
│   ├── sgx_trts_exception.h
│   ├── sgx_trts.h
│   ├── sgx_tseal.h
│   ├── sgx_tstdc.edl
│   ├── sgx_tswitchless.edl
│   ├── sgx_uae_epid.h
│   ├── sgx_uae_launch.h
│   ├── sgx_uae_quote_ex.h
│   ├── sgx_uae_service.h
│   ├── sgx_ukey_exchange.h
│   ├── sgx_urts.h
│   ├── sgx_uswitchless.h
│   ├── sgx_utils.h
│   ├── stdc++
│   └── tlibc
├── lib
│   ├── cve_2020_0551_cf
│   ├── cve_2020_0551_load
│   ├── gdb-sgx-plugin
│   ├── libc++_Changes_SGX.txt
│   ├── libsgx_capable.a
│   ├── libsgx_capable.so
│   ├── libsgx_dcap_tvl.a
│   ├── libsgx_epid_sim.so
│   ├── libsgx_epid.so
│   ├── libsgx_launch_sim.so
│   ├── libsgx_launch.so
│   ├── libsgx_omp.a
│   ├── libsgx_pcl.a
│   ├── libsgx_pclsim.a
│   ├── libsgx_pthread.a
│   ├── libsgx_ptrace.so
│   ├── libsgx_quote_ex_sim.so
│   ├── libsgx_quote_ex.so
│   ├── libsgx_tcmalloc.a
│   ├── libsgx_tcrypto.a
│   ├── libsgx_tcxx.a
│   ├── libsgx_tkey_exchange.a
│   ├── libsgx_tprotected_fs.a
│   ├── libsgx_trts.a
│   ├── libsgx_trts_sim.a
│   ├── libsgx_tservice.a
│   ├── libsgx_tservice_sim.a
│   ├── libsgx_tstdc.a
│   ├── libsgx_tswitchless.a
│   ├── libsgx_uae_service_sim.so
│   ├── libsgx_uae_service.so
│   ├── libsgx_ukey_exchange.a
│   ├── libsgx_uprotected_fs.a
│   ├── libsgx_urts_sim.so
│   ├── libsgx_urts.so
│   ├── libsgx_uswitchless.a
│   └── pkgconfig
├── lib64 -> lib/
├── pkgconfig -> lib/pkgconfig/
├── sdk_libs
│   ├── libsgx_epid_sim.so -> ../lib/libsgx_epid_sim.so
│   ├── libsgx_launch_sim.so -> ../lib/libsgx_launch_sim.so
│   ├── libsgx_quote_ex_sim.so -> ../lib/libsgx_quote_ex_sim.so
│   ├── libsgx_uae_service_sim.so -> ../lib/libsgx_uae_service_sim.so
│   └── libsgx_urts_sim.so -> ../lib/libsgx_urts_sim.so
├── sgxsdk -> .
└── share
    ├── bin
    ├── licenses
    └── SampleCode

20 directories, 94 files

```
