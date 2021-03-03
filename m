From: "xunam" <xunam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gimp plugin wavelet-sharpen replaces gimp on upgrade
Date: Wed, 03 Mar 2021 16:29:09 +0000
Message-ID: <114995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114995
X-GitHub-Login: xunam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Using the current unstable channel, if install `gimp` in my user environment and then do an upgrade, Nix replaces `gimp` with the `wavelet-sharpen` plugin and effectively uninstalls `gimp` itself from the user environment. This does not happen in the stable branch `20.09`.

**To Reproduce**
Here is a transcript of what happens:
```
$ which gimp
which: no gimp in (/run/wrappers/bin:/home/manu/.nix-profile/bin:/etc/profiles/per-user/manu/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
$ nix-env -iA nixpkgs.gimp
installing 'gimp-2.10.22'
$ which gimp
/home/manu/.nix-profile/bin/gimp
$ nix-env -q | grep gimp
gimp-2.10.22
$ nix-env --upgrade
upgrading 'gimp-2.10.22' to 'gimp-2.10.22-plugin-wavelet-sharpen-0.1.2'
$ which gimp
which: no gimp in (/run/wrappers/bin:/home/manu/.nix-profile/bin:/etc/profiles/per-user/manu/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
$ nix-env -q | grep gimp
gimp-2.10.22-plugin-wavelet-sharpen-0.1.2
$ nix-env --uninstall gimp
uninstalling 'gimp-2.10.22-plugin-wavelet-sharpen-0.1.2'
```

**Expected behavior**
I expect `gimp` to be upgraded.

Apparently, the fact that that `gimp-2.10.22-plugin-wavelet-sharpen-0.1.2` contains numbers in the middle is the source of the problem, as if `2.10.22-plugin-wavelet-sharpen-0.1.2` was a version number, and higher than `2.10.22`.

**Notify maintainers**
The `gimp` package is maintained by @jtojnar, I don't know about the `wavelet-sharpen` plugin.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.99, NixOS, 20.09.3246.d4189f68fdb (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(manu): `"nixpkgs-21.05pre273332.5df05c902cd"`
 - channels(root): `"nixos-20.09.3343.8d82c865b41"`
 - nixpkgs: `/home/manu/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gimp
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114995
