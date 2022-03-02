From: "glglwty" <glglwty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFromGitHub doesn't work if there is a branch and tag with the same name
Date: Wed, 02 Mar 2022 04:58:04 +0000
Message-ID: <162454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162454
X-GitHub-Login: glglwty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using fetchFomGithub on a repo with a branch and a tag with the same name, fetchFromGitHub fails. This happens to different packages in nixpkgs and is particularly visible if binary cache is disabled.

### Steps To Reproduce
Fetch `alacritty` with revision directly taken from nixpkgs master:
```
$ nix-shell -E 'with import <nixpkgs> { };  builtins.readDir (   fetchFromGitHub {
                         owner = "alacritty";
                         repo = "alacritty";
                         rev = "v0.10.0";
                         sha256 = "sha256-eVPy47T2wcsN7NxtwMoyuC6loBVXsoJjJ/2q31i3vxQ=";
                       }) ""' --show-trace --check  --option substitute false
building '/nix/store/sclf6z8vrm00v9941jmnqd4n8yyfgawm-source.drv'...

trying https://github.com/alacritty/alacritty/archive/v0.10.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   105  100   105    0     0    867      0 --:--:-- --:--:-- --:--:--   867
unpacking source archive /build/v0.10.0.tar.gz
tar: This does not look like a tar archive

gzip: stdin: not in gzip format
tar: Child returned status 1
tar: Error is not recoverable: exiting now
do not know how to unpack source archive /build/v0.10.0.tar.gz
error: builder for '/nix/store/sclf6z8vrm00v9941jmnqd4n8yyfgawm-source.drv' failed with exit code 1;
       last 10 log lines:
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100   105  100   105    0     0    867      0 --:--:-- --:--:-- --:--:--   867
       > unpacking source archive /build/v0.10.0.tar.gz
       > tar: This does not look like a tar archive
       >
       > gzip: stdin: not in gzip format
       > tar: Child returned status 1
       > tar: Error is not recoverable: exiting now
       > do not know how to unpack source archive /build/v0.10.0.tar.gz
       For full logs, run 'nix log /nix/store/sclf6z8vrm00v9941jmnqd4n8yyfgawm-source.drv'.

       … while realising the context of path '/nix/store/ylbg2llv6ggkvfj7si162p73di41m9zh-source'

       at «string»:1:29:

            1| with import <nixpkgs> { };  builtins.readDir (   fetchFromGitHub {
             |                             ^
            2|     owner = "alacritty";
```
### Expected behavior
nix-shell should succeed

### Additional context
nix document suggests fetchFromGitHub is fetching a tag not a branch. I think it should be implemented as such.

### Notify maintainers
@jonringer

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.8, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(root): `"nixos"`
 - channels(glglwty): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162454
