From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Openmodelica fails to simulate because of GLIBC mismatch
Date: Sun, 15 May 2022 11:34:14 +0000
Message-ID: <173138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173138
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Simulation in Openmodelica's OMEdit fails with some glibc exception. This has worked fine on older nixpkgs versions. The bug looks like this:

```
make -j8 -f FirstExample.makefile
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample.o FirstExample.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_functions.o FirstExample_functions.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_records.o FirstExample_records.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_01exo.o FirstExample_01exo.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_02nls.o FirstExample_02nls.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_03lsy.o FirstExample_03lsy.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_04set.o FirstExample_04set.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_05evt.o FirstExample_05evt.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_06inz.o FirstExample_06inz.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_07dly.o FirstExample_07dly.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_08bnd.o FirstExample_08bnd.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_09alg.o FirstExample_09alg.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_10asr.o FirstExample_10asr.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_11mix.o FirstExample_11mix.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_12jac.o FirstExample_12jac.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_13opt.o FirstExample_13opt.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_14lnz.o FirstExample_14lnz.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_15syn.o FirstExample_15syn.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_16dae.o FirstExample_16dae.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_17inl.o FirstExample_17inl.c
gcc  -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0  -c -o FirstExample_18spd.o FirstExample_18spd.c
gcc -I. -o FirstExample FirstExample.o FirstExample_functions.o FirstExample_records.o FirstExample_01exo.o FirstExample_02nls.o FirstExample_03lsy.o FirstExample_04set.o FirstExample_05evt.o FirstExample_06inz.o FirstExample_07dly.o FirstExample_08bnd.o FirstExample_09alg.o FirstExample_10asr.o FirstExample_11mix.o FirstExample_12jac.o FirstExample_13opt.o FirstExample_14lnz.o FirstExample_15syn.o FirstExample_16dae.o FirstExample_17inl.o FirstExample_18spd.o -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0 -L"/nix/store/yk2hkmrpvc3xhq97frw8s9928b0dl6cv-omlibrary-1.18.0/lib/omlibrary/Modelica 3.2.3"    -Os -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/include/omc/c" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=FirstExample -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=0 -DOMC_NUM_NONLINEAR_SYSTEMS=0 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0 -L"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc" -L"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib" -Wl,-rpath,"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc" -Wl,-rpath,"/nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib"   -Wl,--no-as-needed -Wl,--disable-new-dtags -lSimulationRuntimeC  -L/nix/store/qcwyisiq2nj20lbap6qcrbh88ay2c878-lapack-3/lib -llapack   -lm -lomcgc -lpthread -rdynamic -Wl,--no-undefined 
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libomcgc.so: undefined reference to `__pthread_register_cancel@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/hkb5vrx22dbnpryalcl41240f83llvss-openssl-1.1.1o/lib/libcrypto.so.1.1: undefined reference to `pthread_setspecific@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libSimulationRuntimeC.so: undefined reference to `dlopen@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libomcgc.so: undefined reference to `pthread_kill@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/hkb5vrx22dbnpryalcl41240f83llvss-openssl-1.1.1o/lib/libcrypto.so.1.1: undefined reference to `pthread_rwlock_init@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/h7fcn3sd9jvfqjx1jv6h6v1rvqdnzc20-libkrb5-1.19.2/lib/libkrb5.so.3: undefined reference to `ns_name_uncompress@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libSimulationRuntimeC.so: undefined reference to `fstat64@GLIBC_2.33'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libomcgc.so: undefined reference to `sem_getvalue@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/hkb5vrx22dbnpryalcl41240f83llvss-openssl-1.1.1o/lib/libcrypto.so.1.1: undefined reference to `pthread_rwlock_wrlock@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libSimulationRuntimeC.so: undefined reference to `pthread_attr_getstack@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libomcgc.so: undefined reference to `pthread_mutexattr_init@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libSimulationRuntimeC.so: undefined reference to `dlerror@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libSimulationRuntimeC.so: undefined reference to `pthread_getspecific@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libomcgc.so: undefined reference to `pthread_create@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libomcgc.so: undefined reference to `pthread_mutex_trylock@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libomcgc.so: undefined reference to `sem_init@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libomcgc.so: undefined reference to `pthread_mutexattr_destroy@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libomcgc.so: undefined reference to `sem_destroy@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/imm1valvpdxmdb9crq2gky93hxahphzy-gfortran-11.3.0-lib/lib/libgfortran.so.5: undefined reference to `lstat@GLIBC_2.33'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libomcgc.so: undefined reference to `pthread_cancel@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libomcgc.so: undefined reference to `pthread_mutexattr_settype@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libomcgc.so: undefined reference to `pthread_join@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libSimulationRuntimeC.so: undefined reference to `dlclose@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libomcgc.so: undefined reference to `__pthread_unregister_cancel@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libomcgc.so: undefined reference to `pthread_detach@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/hkb5vrx22dbnpryalcl41240f83llvss-openssl-1.1.1o/lib/libcrypto.so.1.1: undefined reference to `pthread_rwlock_rdlock@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/hkb5vrx22dbnpryalcl41240f83llvss-openssl-1.1.1o/lib/libcrypto.so.1.1: undefined reference to `pthread_key_delete@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libomcgc.so: undefined reference to `sem_post@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libSimulationRuntimeC.so: undefined reference to `fstat@GLIBC_2.33'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libSimulationRuntimeC.so: undefined reference to `stat@GLIBC_2.33'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libSimulationRuntimeC.so: undefined reference to `pthread_once@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libomcgc.so: undefined reference to `sem_wait@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/hkb5vrx22dbnpryalcl41240f83llvss-openssl-1.1.1o/lib/libcrypto.so.1.1: undefined reference to `dladdr@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/hkb5vrx22dbnpryalcl41240f83llvss-openssl-1.1.1o/lib/libcrypto.so.1.1: undefined reference to `pthread_rwlock_destroy@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libSimulationRuntimeC.so: undefined reference to `pthread_key_create@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/hkb5vrx22dbnpryalcl41240f83llvss-openssl-1.1.1o/lib/libcrypto.so.1.1: undefined reference to `pthread_rwlock_unlock@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/5n3q2b2f30g79mfq1v8rlycs1y9h7k9w-omedit-omhome/lib/x86_64-linux-gnu/omc/libSimulationRuntimeC.so: undefined reference to `dlsym@GLIBC_2.34'
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: /nix/store/h7fcn3sd9jvfqjx1jv6h6v1rvqdnzc20-libkrb5-1.19.2/lib/libkrb5.so.3: undefined reference to `res_nsearch@GLIBC_2.34'
collect2: error: ld returned 1 exit status
make: *** [FirstExample.makefile:37: omc_main_target] Error 1
Compilation process failed. Exited with code 2.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. start openmodelica on latest nixpkgs with `nix shell nixpkgs#openmodelica.combined -c OMEdit`
2. open an Example, e.g. click on Modelica -> ComplexBlocks -> Examples -> TestConversionBlock in the left toolbar.
3. Click on Simulate (Green arrow to the left in upper toolbar)
4. check out the log in the bottom

### Expected behavior

Simulation should run without exception and OMEdit should show a plot.

### Notify maintainers

@balodja
@smironov

### Metadata

```
nix flake show nixpkgs
github:nixos/nixpkgs/81626bf4a8b0acf829a267406b7958c2cce0407e
```

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 21.05.4709.88579effa7e (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(xxx): `"home-manager-21.05, nixos-21.05.4116.46251a79f75, unstable"`
 - channels(root): `"nixos-21.05.4709.88579effa7e, home-manager-21.05, nixos-unstable-21.11pre319562.c21ba4f7bb4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173138
