From: "Hyzual" <Hyzual@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add dgoss
Date: Thu, 06 May 2021 14:43:15 +0000
Message-ID: <121929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121929
X-GitHub-Login: Hyzual
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
This is a follow-up to issue #121496 goss.

`dgoss` is a bash script wrapper for `goss`. It helps install and run `goss` inside docker containers and together with `goss` it's very handy to run continuous integration tests when building docker images. For example it lets you build a docker image, run a container with it and validate that the image works as expected, that files have the right permission / mode, that some port is open, that some command gives the expected result, etc. `dgoss` is maintained and released from the same Github repo as `goss`.

I have tried packaging it but since it's a bash script and it's only my second contribution to nixpkgs, I'm having a hard time. I've tried using `pkgs.resholvePackage` to replace references to commands, such as `cp`, `chmod` and so on. `dgoss` relies on a `GOSS_PATH` environment variable and falls back on `which goss` to locate the `goss` binary. I imagine in nixpkgs we could replace this line and "hardcode" `goss` as a dependency of `dgoss`. However, I was not able to do so. I need your help :sweat_smile: :pray: 

Here is my attempt so far: https://github.com/Hyzual/nixpkgs/blob/5fab7908d23bde034688ef1331ca21acfcb4ee78/pkgs/tools/misc/dgoss/default.nix

**Metadata**

* homepage URL: https://github.com/aelsabbahy/goss/tree/master/extras/dgoss
* source URL: https://github.com/aelsabbahy/goss/blob/master/extras/dgoss/dgoss
* license: Apache License 2.0 (`asl20`)
* platforms: From the README it looks like it's linux and Darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121929
