From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam beta client can't find gsettings schemas
Date: Sat, 06 May 2023 03:12:25 +0000
Message-ID: <230246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230246
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The steam client (beta) is attempting to access gsettings schemas and fails.

Exporting `GSETTINGS_SCHEMA_DIR` manually as `"${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}/glib-2.0/schemas/"` fixes the issue.

### Steps To Reproduce
1. opt into the [steam client beta](https://help.steampowered.com/en/faqs/view/276C-85A0-C531-AFA3) (likely don't have gtk3/gsettings-desktop-schema already addressable on the host, not steam-run, `XDG_DATA_DIRS` path)
2. launch steam
3. generate the following error
```
(process:46129): GLib-GIO-ERROR **: 12:27:57.934: No GSettings schemas are installed on the system
<installdir>/Steam/steam.sh: line 798: 46129 Trace/breakpoint trap   (core dumped) "$STEAMROOT/$STEAMEXEPATH" "$@"
```
### Additional context
GSetting should be looking for schema files in `XDG_DATA_DIRS`
BuildFHSEnv moves `gsetting-desktop-schema` schemas to `/usr/share/gsettings`
XDG_DATA_DIRS in the fhsenv doesn't include `/usr/share`
`gsettings-desktop-schema` is being pulled into the fhsenv via `libdbusmenu-gtk2`

It's possible just adding `/usr/share` to the _end_ of the `buildFHSEnv` `XDG_DATA_DIRS` environment variable is the fix. I'm unfamiliar with gsettings. Attempting `XDG_DATA_DIRS=$XDG_DATA_DIRS:/usr/share steam` does not work as `/usr/share` in the fhsenv is missing things `buildFHSEnv` adds in `/run/opengl...`.

### Notify maintainers
@jagajaga

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.110, NixOS, 23.05 (Stoat), 23.05pre481202.3e313808bd2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(<user>): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230246
