From: "NasaGeek" <NasaGeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools: Tag is unnecessarily lowercased in buildImage function
Date: Mon, 08 Mar 2021 22:28:51 +0000
Message-ID: <115455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115455
X-GitHub-Login: NasaGeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If the user passes a tag into the dockerTools.buildImage function, it is lowercased before being applied to the built image. This is unnecessary and unexpected. [Docker permits uppercase characters in tags.](https://docs.docker.com/engine/reference/commandline/tag/#extended-description:~:text=A%20tag%20name%20must%20be%20valid%20ASCII)

**To Reproduce**
Steps to reproduce the behavior:
`badtag.nix`
```
with (import <nixpkgs> {});
dockerTools.buildImage {
  name = "name";
  tag = "TAG";
}
```
```
~ nix-build badtag.nix && docker load -i ./result
these derivations will be built:
  /nix/store/59mway5yrx6z87rlqgqmwdgf6bkc3b5n-docker-layer-name.drv
  /nix/store/5bchi1danzw72mar9838v45y55ipwpim-runtime-deps.drv
  /nix/store/k9i0wcqifsl21pmhifpp6dj4qxrx4llm-docker-image-name.tar.gz.drv
building '/nix/store/59mway5yrx6z87rlqgqmwdgf6bkc3b5n-docker-layer-name.drv'...
No contents to add to layer.
Packing layer...
Finished building layer 'name'
building '/nix/store/5bchi1danzw72mar9838v45y55ipwpim-runtime-deps.drv'...
building '/nix/store/k9i0wcqifsl21pmhifpp6dj4qxrx4llm-docker-image-name.tar.gz.drv'...
Adding layer...
Adding meta...
Cooking the image...
Finished.
/nix/store/rbcvari4swpz2m6yyh4wnyb10jx424yi-docker-image-name.tar.gz
be34169d0aa1: Loading layer [==================================================>]  10.24kB/10.24kB
The image name:tag already exists, renaming the old one with ID sha256:f2037830f22da490f01a93510800120ffeac0f979b201763501394a453cb75d0 to empty string
Loaded image: name:tag
```
**Expected behavior**
Because I specified "TAG" as the image tag, I expect the final line of output to read `Loaded image: name:TAG`.

**Notify maintainers**
@nlewo

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-42-generic, Ubuntu, 18.04.4 LTS (Bionic Beaver)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(jonathan.cone): `"nixpkgs-20.09.2238.b94726217f7"`
 - channels(root): `"nixpkgs-21.03pre244772.502845c3e31"`
 - channels(chris.roberts): `"nixpkgs-20.09.2947.2b9daa020d4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
Uncertain

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115455
