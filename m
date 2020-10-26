From: "terinjokes" <terinjokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome-beta has broken libxkbcommon dependency
Date: Mon, 26 Oct 2020 17:59:16 +0000
Message-ID: <101782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101782
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Google Chrome Beta no longer launches after upgrading to 87.0.4280.27.

**To Reproduce**
```
$ /nix/store/l1z222qw89s3m61s2nbgddbwnfsml2k9-google-chrome-beta-87.0.4280.27/bin/google-chrome-beta
/nix/store/l1z222qw89s3m61s2nbgddbwnfsml2k9-google-chrome-beta-87.0.4280.27/share/google/chrome-beta/google-chrome-beta: error while loading shared libraries: libxkbcommon.so.0: cannot open shared object file: No such file or directory

$ ldd /nix/store/l1z222qw89s3m61s2nbgddbwnfsml2k9-google-chrome-beta-87.0.4280.27/share/google/chrome-beta/chrome | grep libxkbcommon
	libxkbcommon.so.0 => not found
	libxkbcommon.so.0 => /nix/store/s33b1nhsq929l17j1i1kq8838aycim0g-libxkbcommon-0.10.0/lib/libxkbcommon.so.0 (0x00007f9eddec5000)
```

**Expected behavior**
Google Chrome Beta should launch.

**Notify maintainers**
@msteen @colemickens 

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.03.3178.a26e92a67d8 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.3178.a26e92a67d8, unstable-21.03pre248308.5d0e2dedd55"`
 - channels(terin): `"home-manager-20.03, unstable-21.03pre248308.5d0e2dedd55"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101782
