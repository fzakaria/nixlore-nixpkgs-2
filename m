From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsPackages.elpy won't build
Date: Mon, 13 Dec 2021 16:54:27 +0000
Message-ID: <150568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150568
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Package fails to install with a permissions error copying between store locations

### Steps To Reproduce

`nix-shell -p 'emacsPackages.elpy'`

### Expected behavior

The package to install

### Error

```
nix-shell -p 'emacsPackages.elpy'
these 8 derivations will be built:
  /nix/store/vfrcxsbjizilbj7kznq03iyp68haxfia-source.drv
  /nix/store/01wi0v6j62azzj1k0x6750nf600xclq9-emacs-highlight-indentation-20210221.1418.drv
  /nix/store/hkbi32j2gmp7bbx5lha1lmq5i90ff5iz-source.drv
  /nix/store/cpjkikkldwwzdx9hlzn24bpqv47dsac3-emacs-company-20211112.2354.drv
  /nix/store/pqirnjjidwr612yz36q8k2bkrqrmxy8s-source.drv
  /nix/store/b5g14p7xi4rvk9xq4hvarpvhx2dl1cb0-yasnippet-recipe.drv
  /nix/store/xi7llqxi0ab4sdadhdlh7pw74kdixvk8-emacs-yasnippet-20200604.246.drv
  /nix/store/14v757nh2csm20brv4xpxzw5gvh0raz9-emacs-elpy-20210630.2317.drv
building '/nix/store/pqirnjjidwr612yz36q8k2bkrqrmxy8s-source.drv'...

trying https://github.com/jorgenschaefer/elpy/archive/8d0de310d41ebf06b22321a8534546447456870c.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   161  100   161    0     0    746      0 --:--:-- --:--:-- --:--:--   748
100  172k  100  172k    0     0   295k      0 --:--:-- --:--:-- --:--:--  295k
unpacking source archive /tmp/nix-build-source.drv-0/8d0de310d41ebf06b22321a8534546447456870c.tar.gz
mv: cannot move '/tmp/nix-build-source.drv-0/unpack/elpy-8d0de310d41ebf06b22321a8534546447456870c' to '/nix/store/c0751mv2jp9q8xrbba1k28dapnji7z85-source': Permission denied
error: builder for '/nix/store/pqirnjjidwr612yz36q8k2bkrqrmxy8s-source.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/14v757nh2csm20brv4xpxzw5gvh0raz9-emacs-elpy-20210630.2317.drv' failed to build
```

### Additional context
Add any other context about the problem here.

### Notify maintainers

From authors of  https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json

@AndersonTorres @shlevy @spacekitteh @adisbladis 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
- system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-17763-Microsoft, Ubuntu, 20.04.3 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(chris): `"nixpkgs-22.05pre336690.f225322e3be"`
 - nixpkgs: `/home/chris/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
emacsPackages.elpy
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150568
