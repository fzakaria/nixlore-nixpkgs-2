From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swtpm: fix build on darwin
Date: Thu, 10 Mar 2022 17:05:55 +0000
Message-ID: <163569.rc823952912@nixpkgs.nixlore.dev>
In-Reply-To: <163569.rc823944143@nixpkgs.nixlore.dev>
References: <163569@nixpkgs.nixlore.dev> <163569.rc823944143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163569#discussion_r823952912
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/swtpm/default.nix b/pkgs/tools/security/swtpm/default.nix
> @@ -61,7 +66,7 @@ stdenv.mkDerivation rec {
>          '# define CERTTOOL_NAME "${gnutls}/bin/certtool"'
>    '';
>  
> -  doCheck = true;
> +  doCheck = stdenv.isLinux;

Current status of tests. cuse tests are being skipped -- there's enough wacky stuff happening with gnutls on the path and other packages (plus the fact that the homebrew tap I know about doesn't even do tests: https://github.com/spikespaz/homebrew-jacob/blob/master/libtpms.rb) that I figured getting it to build at all would be an improvement!

```
SKIP: test_vtpm_proxy
SKIP: test_ctrlchannel4
PASS: test_encrypted_state
PASS: test_getcap
PASS: test_hashing
PASS: test_hashing2
FAIL: test_init
PASS: test_locality
PASS: test_migration_key
PASS: test_parameters
PASS: test_resume_volatile
PASS: test_save_load_encrypted_state
SKIP: test_ctrlchannel3
PASS: test_setbuffersize
PASS: test_save_load_state
PASS: test_volatilestate
PASS: test_tpm_probe
SKIP: test_tpm12
PASS: test_print_capabilities
SKIP: test_ctrlchannel2
PASS: test_wrongorder
PASS: test_print_states
PASS: test_swtpm_setup_overwrite
PASS: test_swtpm_setup_misc
SKIP: test_tpm2_ctrlchannel2
PASS: test_swtpm_setup_file_backend
FAIL: test_ctrlchannel
SKIP: test_commandline
SKIP: test_tpm2_file_permissions
FAIL: test_swtpm_bios
SKIP: test_tpm2_vtpm_proxy
PASS: test_tpm2_getcap
PASS: test_tpm2_encrypted_state
PASS: test_tpm2_locality
PASS: test_tpm2_hashing3
PASS: test_tpm2_hashing
PASS: test_tpm2_derived_keys
PASS: test_tpm2_init
PASS: test_tpm2_hashing2
PASS: test_tpm2_savestate
PASS: test_tpm2_save_load_encrypted_state
PASS: test_tpm2_save_load_state
SKIP: test_tpm2_save_load_state_2
SKIP: test_tpm2_save_load_state_2_linear
SKIP: test_tpm2_save_load_state_2_block
SKIP: test_tpm2_save_load_state_3
PASS: test_tpm2_setbuffersize
PASS: test_tpm2_print_states
PASS: test_tpm2_resume_volatile
PASS: test_tpm2_print_capabilities
PASS: test_tpm2_wrongorder
PASS: test_tpm2_volatilestate
PASS: test_tpm2_probe
FAIL: test_tpm2_swtpm_bios
PASS: test_swtpm_cert
SKIP: test_samples_create_tpmca
FAIL: test_swtpm_setup_create_cert
PASS: test_tpm2_swtpm_cert
PASS: test_tpm2_swtpm_setup_overwrite
SKIP: test_tpm2_ibmtss2
SKIP: test_tpm2_partial_reads
PASS: test_tpm2_swtpm_cert_ecc
FAIL: test_tpm2_swtpm_localca
FAIL: test_tpm2_migration_key
SKIP: test_tpm2_swtpm_localca_pkcs11.test
FAIL: test_tpm2_swtpm_setup_create_cert
PASS: test_tpm2_parameters
PASS: test_tpm2_save_load_state_da_timeout
=======================================
   swtpm 0.7.1: tests/test-suite.log
=======================================

# TOTAL: 68
# PASS:  43
# SKIP:  17
# XFAIL: 0
# FAIL:  8
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

SKIP: test_vtpm_proxy
=====================

Need to be root to run this test.
SKIP test_vtpm_proxy (exit status: 77)

SKIP: test_tpm2_vtpm_proxy
==========================

Need to be root to run this test.
SKIP test_tpm2_vtpm_proxy (exit status: 77)

SKIP: test_commandline
======================

This test only runs only Linux.
SKIP test_commandline (exit status: 77)

FAIL: test_ctrlchannel
======================

stat: invalid option -- '%'
Try 'stat --help' for more information.
Filemode bits are wrong
Expected: 621
Actual  : 
FAIL test_ctrlchannel (exit status: 1)

SKIP: test_ctrlchannel2
=======================

/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/src/swtpm/swtpm does not support chardev interface
SKIP test_ctrlchannel2 (exit status: 77)

SKIP: test_ctrlchannel3
=======================

Need Linux to run UnixIO test for CMD_SET_DATAFD.
SKIP test_ctrlchannel3 (exit status: 77)

SKIP: test_ctrlchannel4
=======================

/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/src/swtpm/swtpm does not support chardev interface
SKIP test_ctrlchannel4 (exit status: 77)

FAIL: test_init
===============

Need Linux to run test with CUSE interface.
Need Linux to run test with CUSE interface.
==== Starting swtpm with interfaces socket+socket ====
swtpm: Data client disconnected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
Error: socket+socket TPM did not write pidfile.
_test_init: line 20: 31540 Killed: 9               ${SWTPM_EXE} socket "$@" ${SWTPM_TEST_SECCOMP_OPT} --server type=tcp,port=${SWTPM_SERVER_PORT}${swtpm_server_disconnect} --ctrl type=tcp,port=${SWTPM_CTRL_PORT}
FAIL test_init (exit status: 1)

FAIL: test_swtpm_bios
=====================

Need Linux to run test with CUSE interface.
Need Linux to run test with CUSE interface.
==== Starting swtpm with interfaces socket+socket ====
swtpm: Data client disconnected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
Error: socket+socket TPM did not write pidfile.
_test_swtpm_bios: line 21: 35626 Killed: 9               ${SWTPM_EXE} socket "$@" ${SWTPM_TEST_SECCOMP_OPT} --server type=tcp,port=${SWTPM_SERVER_PORT}${swtpm_server_disconnect} --ctrl type=tcp,port=${SWTPM_CTRL_PORT}
FAIL test_swtpm_bios (exit status: 1)

SKIP: test_tpm12
================

SKIP test_tpm12 (exit status: 77)

SKIP: test_tpm2_ctrlchannel2
============================

/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/src/swtpm/swtpm does not support chardev interface
SKIP test_tpm2_ctrlchannel2 (exit status: 77)

SKIP: test_tpm2_file_permissions
================================

Need to be root to run this test.
SKIP test_tpm2_file_permissions (exit status: 77)

FAIL: test_tpm2_migration_key
=============================

Need Linux to run test with CUSE interface.
Need Linux to run test with CUSE interface.
==== Starting swtpm with interfaces socket+socket ====
stat: invalid option -- '%'
Try 'stat --help' for more information.
Error: Unexpected size of volatile state file.
       Expected file with size of ^([5689][0-9]{3})$, found  bytes.
_test_tpm2_migration_key: line 16: 43240 Killed: 9               ${SWTPM_EXE} socket "$@" ${SWTPM_TEST_SECCOMP_OPT} --server type=tcp,port=${SWTPM_SERVER_PORT}${swtpm_server_disconnect} --ctrl type=tcp,port=${SWTPM_CTRL_PORT}
FAIL test_tpm2_migration_key (exit status: 1)

SKIP: test_tpm2_partial_reads
=============================

Need Linux to run test with CUSE interface.
SKIP test_tpm2_partial_reads (exit status: 77)

SKIP: test_tpm2_save_load_state_2
=================================

SWTPM_TEST_IBMTSS2 must be set to run this test.
SKIP test_tpm2_save_load_state_2 (exit status: 77)

SKIP: test_tpm2_save_load_state_2_linear
========================================

SWTPM_TEST_IBMTSS2 must be set to run this test.
SKIP test_tpm2_save_load_state_2_linear (exit status: 77)

SKIP: test_tpm2_save_load_state_2_block
=======================================

This test currently only runs on Linux.
SKIP test_tpm2_save_load_state_2_block (exit status: 77)

SKIP: test_tpm2_save_load_state_3
=================================

SWTPM_TEST_IBMTSS2 must be set to run this test.
SKIP test_tpm2_save_load_state_3 (exit status: 77)

FAIL: test_tpm2_swtpm_bios
==========================

Need Linux to run test with CUSE interface.
Need Linux to run test with CUSE interface.
==== Starting swtpm with interfaces socket+socket ====
swtpm: Data client disconnected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
stat: invalid option -- '%'
Try 'stat --help' for more information.
/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests/common: line 43: [: !=: unary operator expected
Error: socket+socket TPM did not write pidfile.
_test_tpm2_swtpm_bios: line 20: 41275 Killed: 9               ${SWTPM_EXE} socket "$@" ${SWTPM_TEST_SECCOMP_OPT} --server type=tcp,port=${SWTPM_SERVER_PORT}${swtpm_server_disconnect} --ctrl type=tcp,port=${SWTPM_CTRL_PORT}
FAIL test_tpm2_swtpm_bios (exit status: 1)

SKIP: test_tpm2_ibmtss2
=======================

SKIP test_tpm2_ibmtss2 (exit status: 77)

SKIP: test_samples_create_tpmca
===============================

Need to be root to run this test.
SKIP test_samples_create_tpmca (exit status: 77)

FAIL: test_swtpm_setup_create_cert
==================================

TPM is listening on Unix socket.
Error: Could not run /private/tmp/nix-build-swtpm-0.7.1.drv-0/source/src/swtpm_setup/swtpm_setup.
Setup Logfile:
Starting vTPM manufacturing as _nixbld1:nixbld @ Thu 10 Mar 2022 05:01:15 PM UTC
Successfully created EK.
  Invoking /private/tmp/nix-build-swtpm-0.7.1.drv-0/source/src/swtpm_localca/swtpm_localca --type ek --ek e7ae2480a02e71aa1a28a9b79b606037db0d07f872f9618fd6287c6e5fc1f57506444ea21185451b75a7f24aed2976bd39ef51262f5a13a5400f15e6ffafdb2182cac4ad0ce2034da3c1cbb5a1a14ddec87077f20f00ba8e2cc956ef7daef743baff424f967bfc3e642ee1227bceec711c3e27804fcd3e4f5047d71c7988be8bcf416935923a3fed7a4fb3369ac852f399eb701687b51a7f59ddda278d1ecc568f512848992acdddb524091c62c0468e24f0ca5c9995a4820431812cbec297958c288f2fe5b767a5024174c21b2c7d27dadc77eaff8a198ba02d4bf2dd0565a3ccad01a7b039a1df9a42ab0c25b013c7176e053d07ae2ca26e3e9f17d2fb42c3 --dir /private/tmp/nix-build-swtpm-0.7.1.drv-0/swtpm_setup.certs.UYGRI1 --logfile /private/tmp/nix-build-swtpm-0.7.1.drv-0/tmp.M36nVCOFAT/logfile --tpm-spec-family 1.2 --tpm-spec-level 2 --tpm-spec-revision 116 --tpm-manufacturer id:00001014 --tpm-model swtpm --tpm-version id:00740001 --configfile /private/tmp/nix-build-swtpm-0.7.1.drv-0/tmp.M36nVCOFAT/swtpm-localca.conf --optsfile /private/tmp/nix-build-swtpm-0.7.1.drv-0/tmp.M36nVCOFAT/swtpm-localca.options
Creating root CA and a local CA's signing key and issuer cert.
Could not find gnutls-certtool in PATH.
Error creating local CA's signing key and cert.
swtpm_localca exit with status 1: 
An error occurred. Authoring the TPM state failed.
Error getting next filename: No child processes
Ending vTPM manufacturing @ Thu 10 Mar 2022 05:01:15 PM UTC
FAIL test_swtpm_setup_create_cert (exit status: 1)

FAIL: test_tpm2_swtpm_localca
=============================

Could not find gnutls-certtool in PATH.
Error creating local CA's signing key and cert.
Creating root CA and a local CA's signing key and issuer cert.
Error: Test with parameters '--allow-signing' failed.
FAIL test_tpm2_swtpm_localca (exit status: 1)

SKIP: test_tpm2_swtpm_localca_pkcs11
====================================

Could not setup softhsm:
Need softhsm2-util from softhsm2 package
softhsm needs to be v2.3.0 or greater and pkcs11 correctly configured
Need softhsm2-util from softhsm2 package
SKIP test_tpm2_swtpm_localca_pkcs11.test (exit status: 77)

FAIL: test_tpm2_swtpm_setup_create_cert
=======================================

Default TPM 'swtpm' could not be found and was not provided using --tpm
.Testing with RSA keysize 2048
TPM is listening on Unix socket.
Error: Could not run /private/tmp/nix-build-swtpm-0.7.1.drv-0/source/src/swtpm_setup/swtpm_setup.
Logfile output:
Starting vTPM manufacturing as _nixbld1:nixbld @ Thu 10 Mar 2022 05:01:20 PM UTC
Successfully created RSA 2048 EK with handle 0x81010001.
Successfully created NVRAM area 0x1c00004 for RSA 2048 EK template.
  Invoking /private/tmp/nix-build-swtpm-0.7.1.drv-0/source/src/swtpm_localca/swtpm_localca --type ek --ek abee72434087dad5b8982c3e71e1646ffba47c2acad8e1bdb9e04585238d4371950886a4429dc14a93ad67b6aff0f409212e77e63fbbc4e40ad70f15b5b79541899ea4683fa675302ed627b010336090ee390fa90272a8a280940eac8a2c105c493cf86bf97e51ddbf21a97d6c8f01f6ec4dcaffd7ad7479e36f837eadd0c7a18dccb174bcea90c842986209ccbde69648f7bf5ec36f474f30adfe68f8812fd73d1710590f236e25e0b440e93bfc0688278e06470ff20820716ea02d8734a9f71f17f3f5dc8b1d1674f740b1dd1de8e795e03c9e8fe8c563c4f19314f378784a278ed6818230c3dc9da5258bcfab98a7b4ed276712d83d184b4974ca71eedfd7 --dir /private/tmp/nix-build-swtpm-0.7.1.drv-0/swtpm_setup.certs.DRBXI1 --logfile /tmp/path with spaces.MeGMRw/logfile --tpm-spec-family 2.0 --tpm-spec-level 0 --tpm-spec-revision 164 --tpm-manufacturer id:00001014 --tpm-model swtpm --tpm-version id:20191023 --tpm2 --configfile /tmp/path with spaces.MeGMRw/swtpm-localca.conf --optsfile /tmp/path with spaces.MeGMRw/swtpm-localca.options
Creating root CA and a local CA's signing key and issuer cert.
Could not find gnutls-certtool in PATH.
Error creating local CA's signing key and cert.
swtpm_localca exit with status 1: 
An error occurred. Authoring the TPM state failed.
Error getting next filename: No child processes
Ending vTPM manufacturing @ Thu 10 Mar 2022 05:01:20 PM UTC
FAIL test_tpm2_swtpm_setup_create_cert (exit status: 1)

============================================================================
Testsuite summary for swtpm 0.7.1
============================================================================
# TOTAL: 68
# PASS:  43
# SKIP:  17
# XFAIL: 0
# FAIL:  8
# XPASS: 0
# ERROR: 0
============================================================================
See tests/test-suite.log
============================================================================
make[3]: *** [Makefile:738: test-suite.log] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests'
make[2]: *** [Makefile:846: check-TESTS] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests'
make[1]: *** [Makefile:1381: check-am] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests'
make: *** [Makefile:479: check-recursive] Error 1
error: builder for '/nix/store/jz9gcvgvwy7wb7rh5ap5c5im1fnr8z3k-swtpm-0.7.1.drv' failed with exit code 2;
       last 10 log lines:
       > ============================================================================
       > See tests/test-suite.log
       > ============================================================================
       > make[3]: *** [Makefile:738: test-suite.log] Error 1
       > make[3]: Leaving directory '/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests'
       > make[2]: *** [Makefile:846: check-TESTS] Error 2
       > make[2]: Leaving directory '/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests'
       > make[1]: *** [Makefile:1381: check-am] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-swtpm-0.7.1.drv-0/source/tests'
       > make: *** [Makefile:479: check-recursive] Error 1
       For full logs, run 'nix log /nix/store/jz9gcvgvwy7wb7rh5ap5c5im1fnr8z3k-swtpm-0.7.1.drv'.
```
