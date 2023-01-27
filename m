From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `libreoffice-fresh` fails to build
Date: Fri, 27 Jan 2023 16:54:47 +0000
Message-ID: <212985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212985
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Use nixos-unstable
2. add libreoffice-fresh to system packages
3. `nixos-rebuild switch` (I used a flake here with "latest" nixos-unstable in the inputs)
4. Keep an eye on the logs, libreoffice-fresh will fail to build

### Build log
```log
error: builder for '/nix/store/xym732fvirz1xd0xwi2i8f874sssf0kn-libreoffice-7.4.2.3.drv' failed with exit code 1;
       last 20 log lines:
       > checking whether the Boost::Filesystem library is available... yes
       > checking for exit in -lboost_filesystem... yes
       > checking whether the Boost::IOStreams library is available... yes
       > checking for exit in -lboost_iostreams... yes
       > checking whether the Boost::Locale library is available... yes
       > checking for exit in -lboost_locale... yes
       > checking for boost/shared_ptr.hpp... yes
       > checking for boost/spirit/include/classic_core.hpp... yes
       > checking which mdds to use... external
       > checking for mdds-2.0 >= 2.0.0... no
       > configure: error: Package requirements (mdds-2.0 >= 2.0.0) were not met:
       >
       > No package 'mdds-2.0' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables MDDS_CFLAGS
       > and MDDS_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
```

### Additional context

`nix build nixpkgs#libreoffice-fresh` does build the package perfectly fine. Yet it cannot build in a rebuild switch.

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7, NixOS, 23.05 (Stoat), 23.05.20230123.1b1f506`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.1`
 - channels(notashelf): `"home-manager"`
 - nixpkgs: `/nix/store/ismzj4bksv54y4x2b9spfvk9mqhbcwf8-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212985
