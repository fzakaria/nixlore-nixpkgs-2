From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pynitrokey
Date: Wed, 31 May 2023 19:20:36 +0000
Message-ID: <235251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235251
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *pynitrokey* ⇾ `NIXPKGS_ALLOW_UNFREE=1 nix-shell -p pynitrokey`

### Build log
```
Processing ./spsdk-1.6.3-py3-none-any.whl
[ 33%] Building C object CMakeFiles/nrf_ble_driver_obj_sd_api_v2.dir/src/sd_api_v2/sdk/components/serialization/application/codecs/s130/serializers/ble_gap_evt_passkey_display.c.o
Requirement already satisfied: colorama<1,>=0.4.4 in /nix/store/qdxhplzg9jn41w6dcmjc667sgdq9c4gh-python3.10-colorama-0.4.6/lib/python3.10/site-packages (from spsdk==1.6.3) (0.4.6)
ERROR: Could not find a version that satisfies the requirement bincopy<17.11 (from spsdk) (from versions: none)
ERROR: No matching distribution found for bincopy<17.11
[ 34%] Building CXX object CMakeFiles/nrf_ble_driver_obj_sd_api_v3.dir/src/common/transport/h5.cpp.o
[ 35%] Building C object CMakeFiles/nrf_ble_driver_obj_sd_api_v2.dir/src/sd_api_v2/sdk/components/serialization/application/codecs/s130/serializers/ble_gap_evt_rssi_changed.c.o
[ 35%] Building CXX object CMakeFiles/nrf_ble_driver_obj_sd_api_v6.dir/src/sd_api_v6/ble_gatts_impl.cpp.o
[ 35%] Building C object CMakeFiles/nrf_ble_driver_obj_sd_api_v2.dir/src/sd_api_v2/sdk/components/serialization/application/codecs/s130/serializers/ble_gap_evt_scan_req_report.c.o
[ 35%] Building CXX object CMakeFiles/nrf_ble_driver_obj_sd_api_v3.dir/src/common/transport/h5_transport.cpp.o
[ 35%] Building C object CMakeFiles/nrf_ble_driver_obj_sd_api_v2.dir/src/sd_api_v2/sdk/components/serialization/application/codecs/s130/serializers/ble_gap_evt_sec_info_request.c.o

error: builder for '/nix/store/y5wyaszykxv57gpfnp74hpimw47wh3wl-python3.10-spsdk-1.6.3.drv' failed with exit code 1;
       last 10 log lines:
       > /build/source
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./spsdk-1.6.3-py3-none-any.whl
       > Requirement already satisfied: colorama<1,>=0.4.4 in /nix/store/qdxhplzg9jn41w6dcmjc667sgdq9c4gh-python3.10-colorama-0.4.6/lib/python3.10/site-packages (from spsdk==1.6.3) (0.4.6)
       > ERROR: Could not find a version that satisfies the requirement bincopy<17.11 (from spsdk) (from versions: none)
       > ERROR: No matching distribution found for bincopy<17.11
       >
       For full logs, run 'nix log /nix/store/y5wyaszykxv57gpfnp74hpimw47wh3wl-python3.10-spsdk-1.6.3.drv'.
error (ignored): error: cannot unlink '/tmp/nix-build-pc-ble-driver-4.1.4.drv-1/source/build/CMakeFiles/nrf_ble_driver_obj_sd_api_v2.dir/src/sd_api_v2/sdk/components/serialization/application/codecs/s130/serializers': Directory not empty
error: 1 dependencies of derivation '/nix/store/2iz5hlln138pvnaq17mb6a7dxh4whr5s-pynitrokey-0.4.27.drv' failed to build

```
### Notify maintainers

@frogamic

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
dark@onion ~ via 🐍
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10-zen2, NixOS, 22.11 (Raccoon), 22.11.4433.9af373a6164`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-unstable"`
 - channels(dark): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235251
