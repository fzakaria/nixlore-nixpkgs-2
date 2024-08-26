From: "oknyshuk" <oknyshuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tpm2: fix unconfigured fapi-config.json
Date: Mon, 26 Aug 2024 18:42:23 +0000
Message-ID: <240800.c2310837856@nixpkgs.nixlore.dev>
In-Reply-To: <240800@nixpkgs.nixlore.dev>
References: <240800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240800#issuecomment-2310837856
X-GitHub-Login: oknyshuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

come on, is there really no way to fix/supress this?
```
❯ git push
WARNING:fapi:src/tss2-fapi/ifapi_io.c:339:ifapi_io_check_create_dir() Directory /nix/store/2snfckqypc7k4cqqsshff6h8vqpy2jgb-tpm2-tss-4.1.1/var/lib/tpm2-tss/system/keystore/policy does not exist, creating
ERROR:fapi:src/tss2-fapi/ifapi_helpers.c:1055:create_dirs() mkdir not possible: -1 /nix/store/2snfckqypc7k4cqqsshff6h8vqpy2jgb-tpm2-tss-4.1.1/var/lib/tpm2-tss/system/keystore/policy
ERROR:fapi:src/tss2-fapi/ifapi_helpers.c:1082:ifapi_create_dirs() ErrorCode (0x0006000b) Create directories for /nix/store/2snfckqypc7k4cqqsshff6h8vqpy2jgb-tpm2-tss-4.1.1/var/lib/tpm2-tss/system/keystore/policy
ERROR:fapi:src/tss2-fapi/ifapi_io.c:342:ifapi_io_check_create_dir() ErrorCode (0x0006000b) Directory /nix/store/2snfckqypc7k4cqqsshff6h8vqpy2jgb-tpm2-tss-4.1.1/var/lib/tpm2-tss/system/keystore/policy can't be created.
ERROR:fapi:src/tss2-fapi/ifapi_policy_store.c:115:ifapi_policy_store_initialize() ErrorCode (0x0006000b) Policy directory /nix/store/2snfckqypc7k4cqqsshff6h8vqpy2jgb-tpm2-tss-4.1.1/var/lib/tpm2-tss/system/keystore/policy can't be created.
ERROR:fapi:src/tss2-fapi/api/Fapi_Initialize.c:218:Fapi_Initialize_Finish() ErrorCode (0x0006000b) Keystore could not be initialized.
WARNING: Listing FAPI token objects failed: "fapi:A parameter has a bad value"
Please see https://github.com/tpm2-software/tpm2-pkcs11/blob/1.9.0/docs/FAPI.md for more details
WARNING: FAPI backend was not initialized.
Enumerating objects: 7, done.
Counting objects: 100% (7/7), done.
Delta compression using up to 8 threads
Compressing objects: 100% (4/4), done.
Writing objects: 100% (4/4), 746 bytes | 746.00 KiB/s, done.
Total 4 (delta 3), reused 0 (delta 0), pack-reused 0 (from 0)
...
```
