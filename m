From: "moben" <moben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sat, 24 Oct 2020 12:22:20 +0000
Message-ID: <100655.c715907259@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-715907259
X-GitHub-Login: moben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, here is a log with with `PRESSURE_VESSEL_VERBOSE=1`:

https://gist.github.com/moben/26dfe84ea4208bee42d98f40dd180c40

Full list of changes to get to this point:

1. Added `/bin/ldconfig -C /etc/ld.so.cache` to the top of `SteamLinuxRuntime_soldier/_start-container-in-background`.
2. Added `--filesystem=/nix` to the other `--filesystem` parameters in `SteamLinuxRuntime_soldier/_start-container-in-background`.
3. exported `PRESSURE_VESSEL_VERBOSE=1` in `SteamLinuxRuntime_soldier/_v2-entry-point` as it wasn't propagated when set as a launch option in steam.

```python3: error while loading shared libraries: libexpat.so.1: cannot open shared object file: No such file or directory
pressure-vessel-launcher[669]: Child 715 died: wait status 32512
pressure-vessel-launch[702]: child 715 exited: wait status 32512
pressure-vessel-launch[702]: child exit code 715: 127
pressure-vessel-launch[702]: Exiting with status 127
/data/src/clientdll/installscript_posix.cpp (419) : Assertion Failed: Standalone evaluator returned error code for app 418530
/data/src/clientdll/installscript_posix.cpp (419) : Assertion Failed: Standalone evaluator returned error code for app 418530
```
seems relevant. Looks like either libexpat is missing from the container that steam runs in on NixOS to simulate something close to an FHS environment or a python3 from the runtime is called but can't find the lib from the runtime?

Edit:
Tried adding libexpat to the environment the steam client runs in, but the error remains. (might have made a mistake when adding the lib, https://github.com/moben/nixpkgs/commit/eada9fac16b09c7c45ea6994c206fd3f3203db33)
