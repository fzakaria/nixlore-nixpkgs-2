From: "mattwynne" <mattwynne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: size_ < capacity_' failed. error trying to install chromium package
Date: Mon, 10 May 2021 23:23:02 +0000
Message-ID: <122504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122504
X-GitHub-Login: mattwynne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Trying to run `nix-env --install chromium` in an Ubuntu 20.04 docker container, we get the error `nix-env: src/libexpr/attr-set.hh:54: void nix::Bindings::push_back(const nix::Attr&): Assertion `size_ < capacity_' failed.`

**To Reproduce**
Steps to reproduce the behavior:
1. Create a Dockerfile like this:
```
FROM ubuntu:20.04

ENV USER=cukebot
ENV UID=1000
ENV GID=2000

RUN addgroup --gid "$GID" "$USER" \
    && adduser \
    --disabled-password \
    --gecos "" \
    --ingroup "$USER" \
    --uid "$UID" \
    --shell /bin/bash \
    "$USER"

RUN mkdir /nix && chown -R $USER /nix

USER $USER

RUN (curl -L https://nixos.org/nix/install | sh)
RUN . /home/$USER/.nix-profile/etc/profile.d/nix.sh && nix-env --install chromium
RUN cp ~/.nix-profile/bin/chromium-browser /usr/bin/
```
2. Try to build the container with `docker build .`

**Expected behavior**
Chromium installs

**Additional context**
I'm sure this has worked at some point, but it's stopped working.

**Notify maintainers**

**Metadata**

 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.25-linuxkit, Ubuntu, 20.04.2 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(cukebot): `"nixpkgs-21.05pre288317.357e6b3560f"`
 - nixpkgs: `/home/cukebot/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122504
