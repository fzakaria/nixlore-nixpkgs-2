From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running unstable apps on 20.03 can corrupt the font cache
Date: Tue, 08 Sep 2020 04:06:40 +0000
Message-ID: <97418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97418
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Running on 20.03, running an app from unstable can break the font cache, requiring it to be removed, or refreshed.

**To Reproduce**

WARNING: this may make your apps, and desktop environment hard to use. Make sure you have a way to non-graphically reset the fontconfig config.

```
# Assuming it runs a31736120c5de6e632f5a0ba1ed34e53fc1c1b00
$ nix-shell -I nixpkgs=channel:nixos-unstable -p piper --run piper
# (Quit piper)

# Assuming it runs 42674051d12540d4a996504990c6ea3619505953
$ nix-shell -I nixpkgs=channel:nixos-20.03 -p piper --run piper
# OBSERVE: fonts are broken
# (Quit piper)

```

To fix, statefully:

```
$ rm -rf ~/.cache/fontconfig
# or
$ fc-cache -r
```

Note that I have only reproduced using piper, but I'm pretty sure any good old app using fontconfig can cause grief.

I also expect that this can, more simply, prevent running 20.03 applications on unstable. This is untested.

Note that this is a user-wide stateful issue. Rebooting the machine does not help (assuming it keeps state). And could even make things worse for the end-user depending on the application. Note that some applications are extremely unhappy with that, like Quassel crashing.

**Expected behavior**

Unstable should not trample user state in a rude way

**Screenshots**

![image](https://user-images.githubusercontent.com/132835/92431843-86474f80-f166-11ea-90e0-2d81604e0121.png)

**Notify maintainers**

Hi @jtojnar fonts wizard. Maybe @worldofpeace have insights too?

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.132, NixOS, 20.03post-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(samuel): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97418
