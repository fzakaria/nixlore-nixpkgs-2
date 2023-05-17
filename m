From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: Use npmConfig and fetchNpmDeps
Date: Wed, 17 May 2023 21:40:33 +0000
Message-ID: <229953.c1552120774@nixpkgs.nixlore.dev>
In-Reply-To: <229953@nixpkgs.nixlore.dev>
References: <229953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229953#issuecomment-1552120774
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, nix-update does not handle npmDeps either. So likely only handles pure `buildNpmPackage` functions. A new update script it is then.
```
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
this derivation will be built:
  /nix/store/vsbdmgmgb3bv14r6pr11fwwm5iy7lfmi-navidrome-0.49.2-go-modules.drv
unpacking sources
unpacking source archive /nix/store/npd9d2m40jcrf4aq24mkyap2i0sq712z-source
source root is source
patching sources
/build/source/ui /build/source
Executing npmConfigHook
Configuring npm

ERROR: no dependencies were specified
Hint: set `npmDeps` if using these hooks individually. If this is happening with `buildNpmPackage`, please open an issue.

error: build of '/nix/store/vsbdmgmgb3bv14r6pr11fwwm5iy7lfmi-navidrome-0.49.2-go-modules.drv' on 'ssh://builder' failed: builder for '/nix/store/vsbdmgmgb3bv14r6pr11fwwm5iy7lfmi-navidrome-0.49.2-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking source archive /nix/store/npd9d2m40jcrf4aq24mkyap2i0sq712z-source
       > source root is source
       > patching sources
       > /build/source/ui /build/source
       > Executing npmConfigHook
       > Configuring npm
       >
       > ERROR: no dependencies were specified
       > Hint: set `npmDeps` if using these hooks individually. If this is happening with `buildNpmPackage`, please open an issue.
       >
       For full logs, run 'nix log /nix/store/vsbdmgmgb3bv14r6pr11fwwm5iy7lfmi-navidrome-0.49.2-go-modules.drv'.
error: builder for '/nix/store/vsbdmgmgb3bv14r6pr11fwwm5iy7lfmi-navidrome-0.49.2-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking source archive /nix/store/npd9d2m40jcrf4aq24mkyap2i0sq712z-source
       > source root is source
       > patching sources
       > /build/source/ui /build/source
       > Executing npmConfigHook
       > Configuring npm
       >
       > ERROR: no dependencies were specified
       > Hint: set `npmDeps` if using these hooks individually. If this is happening with `buildNpmPackage`, please open an issue.
       >
       For full logs, run 'nix log /nix/store/vsbdmgmgb3bv14r6pr11fwwm5iy7lfmi-navidrome-0.49.2-go-modules.drv'.
Traceback (most recent call last):
  File "/nix/store/22hih10w96c1s6n68c0xksmb7d2p2ljz-nix-update-0.17.2/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/22hih10w96c1s6n68c0xksmb7d2p2ljz-nix-update-0.17.2/lib/python3.11/site-packages/nix_update/__init__.py", line 290, in main
    package = update(options)
              ^^^^^^^^^^^^^^^
  File "/nix/store/22hih10w96c1s6n68c0xksmb7d2p2ljz-nix-update-0.17.2/lib/python3.11/site-packages/nix_update/update.py", line 340, in update
    update_go_modules_hash(opts, package.filename, package.go_modules)
  File "/nix/store/22hih10w96c1s6n68c0xksmb7d2p2ljz-nix-update-0.17.2/lib/python3.11/site-packages/nix_update/update.py", line 150, in update_go_modules_hash
    target_hash = nix_prefetch(opts, "go-modules")
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/22hih10w96c1s6n68c0xksmb7d2p2ljz-nix-update-0.17.2/lib/python3.11/site-packages/nix_update/update.py", line 127, in nix_prefetch
    raise UpdateError(
nix_update.errors.UpdateError: failed to retrieve hash when trying to update navidrome.go-modules
