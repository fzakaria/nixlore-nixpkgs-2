From: "vroad" <vroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImage deletes base image's /bin directory
Date: Sun, 24 Jan 2021 10:37:33 +0000
Message-ID: <110696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110696
X-GitHub-Login: vroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If centos image is specified for fromImage argument of dockerTools.buildImage, everything in /bin disappears (except packages installed with nix).

**Steps To Reproduce**

1. clone my repository: https://github.com/vroad/nix-docker-base-image-test
2. nix-build docker.nix
3. docker load -i result
4. Run `docker run --rm -it vroad/docker-base-image-test:latest ls -lah /bin/` to see files from base image is still there.

**Expected behavior**

/bin retains contents from centos image.

**`nix-env --version` output**
nix-env (Nix) 2.3.10

**Additional context**

If I specify empty array to `contents` argument, /bin is retained.

I can't run any RUN instructions on Dockerfile with the newly created docker image as base, because '/bin/sh' no longer exist.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110696
