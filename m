From: "AndreasZeissner" <AndreasZeissner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: redpanda-server
Date: Tue, 05 Sep 2023 22:07:31 +0000
Message-ID: <253529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253529
X-GitHub-Login: AndreasZeissner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. run nix-shell -p redpanda-server

### Build log

```
CMake Error at /nix/store/201j99lxv8i53s946rdgjir9m8npqp44-cmake-3.26.4/share/cmake-3.26/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find LibXml2 (missing: LIBXML2_LIBRARY LIBXML2_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/201j99lxv8i53s946rdgjir9m8npqp44-cmake-3.26.4/share/cmake-3.26/Modules/FindPackageHandleStandardArgs.cmake:600 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/201j99lxv8i53s946rdgjir9m8npqp44-cmake-3.26.4/share/cmake-3.26/Modules/FindLibXml2.cmake:108 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  src/v/cloud_storage_clients/CMakeLists.txt:2 (find_package)


-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/aicgp05vlfvj38iw5licxmiglyg47a3g-redpanda-23.1.13.drv' failed with exit code 1;
       last 10 log lines:
       > -- Found Protobuf: /nix/store/xsdyj4cw24nmmldbmx9f5ibxxczn8dhv-protobuf-3.21.12/lib/libprotobuf.so (found version "3.21.12")
       > CMake Error at /nix/store/201j99lxv8i53s946rdgjir9m8npqp44-cmake-3.26.4/share/cmake-3.26/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
       >   Could NOT find LibXml2 (missing: LIBXML2_LIBRARY LIBXML2_INCLUDE_DIR)
       > Call Stack (most recent call first):
       >   /nix/store/201j99lxv8i53s946rdgjir9m8npqp44-cmake-3.26.4/share/cmake-3.26/Modules/FindPackageHandleStandardArgs.cmake:600 (_FPHSA_FAILURE_MESSAGE)
       >   /nix/store/201j99lxv8i53s946rdgjir9m8npqp44-cmake-3.26.4/share/cmake-3.26/Modules/FindLibXml2.cmake:108 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
       >   src/v/cloud_storage_clients/CMakeLists.txt:2 (find_package)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/aicgp05vlfvj38iw5licxmiglyg47a3g-redpanda-23.1.13.drv'.

```

### Additional context

I tried to install *redpanda-server* which failed with the error above, I tried to reproduce it on multiple nix machines without success. I would dig into it but need some guidance what's happening here.  

### Notify maintainers

@avakhrenev 
@happysalada 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.34, NixOS, 23.05 (Stoat), 23.05.1249.ef0bc397634`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(user): `"home-manager-23.05.tar.gz, nixpkgs"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253529
