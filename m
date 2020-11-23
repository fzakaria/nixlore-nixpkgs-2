From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Melt is missing in `bin` directory of Shotcut
Date: Mon, 23 Nov 2020 12:59:40 +0000
Message-ID: <104666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104666
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It appears that the binary `melt` is not included in the output of the `shotcut` derivation.

**To Reproduce**
Steps to reproduce the behavior:
1. Install `shotcut` in NixOS 20.09.
2. Create a video, e.g. by adding a solid color with “Open Other” → “Color” & dragging it to the timeline.
3. Try to export with default settings.

**Expected behavior**

Video is exported successfully.

**Actual behavior**

Export fails with the following log message:

```
/run/current-system/sw/bin/nice: ‘/nix/store/g3gpyqh79ynj49bc7ivjr08blf5qfajy-shotcut-20.10.31/bin/melt’: No such file or directory
Failed with exit code 127
```

**Workaround**

1. Install `mlt` separately.
2. Find `/tmp/shotcut-*.mlt` file after failed export.
3. Run `melt /tmp/shotcut-*.mlt` to create the exported video.

**Notify maintainers**

- @cillianderoiste
- @woffs
- @peti

**Metadata**

```
~ » nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.18, NixOS, 20.09.1984.9da0758c1cd (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(mfsch): `"nixpkgs-21.03pre252431.4f3475b113c"`
 - channels(root): `"nixos-20.09.1984.9da0758c1cd"`
 - nixpkgs: `/home/mfsch/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: shotcut
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104666
