From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fontconfig configuration files not installed when fonts added to system configuration
Date: Mon, 08 Aug 2022 05:55:05 +0000
Message-ID: <185628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185628
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Some fonts in nixpkgs ship with additional configuration files for fontconfig. However, the NixOS fontconfig module currently does not install these configuration files for fonts included in the system configuration.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `comic-relief` to `fonts.fonts`
2. Rebuild system configuration
3. Observe that `30-comic-sans-ms-alias.conf` is absent from `/etc/fonts/conf.d`

### Expected behavior
When a font package includes a fontconfig file, then that file should be installed into the system’s fontconfig configuration when the font is included in `fonts.fonts`.

### Additional context
There exists an undocumented option `fonts.fontconfig.confPackages`, which is designated as _internal_. Adding font packages to this option will cause its fontconfig configuration files to be installed into `/etc/fonts/conf.d`. We should probably opt to always install additional fontconfig files for any package included in `fonts.fonts`. Alternatively, we could instead document the `confPackages` option and support it externally, although I currently don’t see the benefit it would offer over the former approach.

### Notify maintainers

@jtojnar 
@ttuegel 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.05 (Quokka), 22.05.20220806.72f492e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `""`
 - channels(seb): `""`
 - nixpkgs: `/etc/nixpkgs/channels/stable`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185628
