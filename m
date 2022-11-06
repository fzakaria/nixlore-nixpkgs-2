From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing package.xml in androidenv build-tools and platforms
Date: Sun, 06 Nov 2022 00:35:55 +0000
Message-ID: <199791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199791
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When manually installed through SDK Download Manager, `build-tools` and some other contains `package.xml` file. This doesn't seem to exists on NixOS build. This is the [sample content](https://chromium.googlesource.com/android_tools/+/refs/heads/main/sdk/build-tools/27.0.3/package.xml) of such file.

These file is useful, for example on the case of CapacitorJs, which discover whether the platform has been installed or not. Also other problem arises in some question in StackOverflow.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Android SDK: `nix-shell -p androidenv.androidPkgs_9_0.androidsdk`
2. Get build path `echo $buildInputs`.
3. List the files `ls /nix/store/<hash>-androidsdk/libexec/android-sdk/tools/`
4. See the `package.xml` doesn't exists.

### Expected behavior
It should be there and also other directories like platforms and tools (CMIIW).

### Screenshots
If applicable, add screenshots to help explain your problem.
![Screenshot from 2022-11-06 07-31-52](https://user-images.githubusercontent.com/3030950/200148587-054d924e-154d-4c10-9a67-068e9a79428d.png)

### Additional context
Add any other context about the problem here.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.68, NixOS, 22.05 (Quokka), 22.05.3201.bcc68429a50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-22.05-22.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199791
