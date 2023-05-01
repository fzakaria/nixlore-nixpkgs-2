From: "swrast" <swrast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam / Can't launch Dota 2
Date: Mon, 01 May 2023 13:04:28 +0000
Message-ID: <229284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229284
X-GitHub-Login: swrast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't launch Dota 2 due to these errors:
```
../src/intel/isl/isl.c:2216: FINISHME: ../src/intel/isl/isl.c:isl_surf_supports_ccs: CCS for 3D textures is disabled, but a workaround is available.
```
```
/nix/store/w404s6jvsybzc42xmximnadswyr6km8c-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_hash_table_get_keys_as_array
Failed to load module: /nix/store/w404s6jvsybzc42xmximnadswyr6km8c-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/k5hbdxacamchnff090vywbgvpjfplplf-gvfs-1.50.3/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/k5hbdxacamchnff090vywbgvpjfplplf-gvfs-1.50.3/lib/gio/modules/libgioremote-volume-monitor.so
/nix/store/k5hbdxacamchnff090vywbgvpjfplplf-gvfs-1.50.3/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/k5hbdxacamchnff090vywbgvpjfplplf-gvfs-1.50.3/lib/gio/modules/libgvfsdbus.so
```
```
/home/milk/.local/share/Steam/Steamapps/common/dota 2 beta/game/dota.sh: line 117: 84603 Segmentation fault      (core dumped) ${STEAM_RUNTIME_PREFIX} ${GAME_DEBUGGER} "${GAMEROOT}"/${GAMEEXE} "$@"
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `steam` to `home.packages`
2. Open Steam
3. FInd Dota 2
4. Click "Play"

### Additional context
 - Dota 2 won't launch with steam from both unstable and 22.11 (with Steam Runtime and without).
 - vkcube works
 - glxgears works
 - Another game (Deltarune DEMO) works fine

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.13, NixOS, 22.11 (Raccoon), 22.11.3994.db1e4eeb0f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(milk): `"home-manager-22.11.tar.gz, nixpkgs-unstable"`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229284
