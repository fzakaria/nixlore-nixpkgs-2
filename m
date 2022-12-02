From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build fails in `nix develop` but succeeds in `nix build`: `badPath` not properly configured
Date: Fri, 02 Dec 2022 02:07:02 +0000
Message-ID: <204036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204036
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If I build my C package using `nix build`, it works, but if I use `nix develop` (**outside** of `/tmp`) and run
```
export out=~/tmpdev/bc-build/out
source $stdenv/setup
set +e
genericBuild
```
then my build fails saying that it can't find some local files. After using `NIX_DEBUG=1`, I realize that some files are kicked out in `nix develop`:
```
skipping impure path /home/me/svy16w5chnp01jb3945kb6wj8xsczmbl-source/some/path
[...]
impure path `/home/me/svy16w5chnp01jb3945kb6wj8xsczmbl-source/some/path/lib64/libCorUtility.so.1.0' used in link
```
as a result, the `.h` files are not included and C complains with `Fatal error: blabla.h : No such file or directory`. I realized that it is fired by [this function](https://github.com/NixOS/nixpkgs/blob/112df0e23bc4a14e8c2ad589a3dd808a03425382/pkgs/build-support/wrapper-common/utils.bash#L87-L91) [called in the cc wrapper](https://github.com/NixOS/nixpkgs/blob/975b5083923b915d33dd57670e03553de1e5a3d6/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L69-L96). This also teaches me two things:
1. using `export NIX_ENFORCE_PURITY=0` can be used to bypass this issue
2. `badPath` ([here)](https://github.com/NixOS/nixpkgs/blob/975b5083923b915d33dd57670e03553de1e5a3d6/pkgs/build-support/wrapper-common/utils.bash#L94-L114) is in charge of chosing who is good and who is bad

The only variable that may help us here is `NIX_BUILD_TOP`, but instead of pointing to the current folder `/home/…`, it points to `/tmp/nix-shell.JHZeqE` (not sure if it's a bug or a feature).

Not everybody is aware of `NIX_ENFORCE_PURITY`, and for this reason I think it would be much better to automatically handle this case, either by asking to `nix develop`/`nix-shell` to set it to `0`, or by properly defining `NIX_BUILD_TOP` (or alike) in a nix shell.

## To reproduce

Create a makefile where the `.h` file is in `your_subfolder` and compile using `gcc -I$(PWD)/your_subfolder …`. Then run the above commands in your home folder.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204036
