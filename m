From: "rapto" <rapto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.python-mapnik: lacks Proj support
Date: Tue, 30 Jun 2020 20:52:06 +0000
Message-ID: <91889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91889
X-GitHub-Login: rapto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
No Proj support in python-mapnik

**To Reproduce**
Steps to reproduce the behavior:
```
marcos@acacia:~$ nix-shell -p 'python3.withPackages(ps: with ps; [ python-mapnik ])'
[nix-shell:~]$ python -c "import mapnik;\
p1 = mapnik.Projection('+proj=utm +zone=30 +ellps=GRS80 +units=m +no_defs');\
p2 = mapnik.Projection('+proj=utm +zone=31 +ellps=GRS80 +units=m +no_defs');\
mapnik.ProjTransform(p1,p2)"

Traceback (most recent call last):
  File "<string>", line 1, in <module>
RuntimeError: Cannot initialize projection 'EPSG:23030 ' without proj4 support (-DMAPNIK_USE_PROJ4)

```
**Expected behavior**
It seems that all the Proj machinery is in place,

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@matthewbauer

**Metadata**
```
marcos@acacia:~/src/mapnik$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/9k0h8l1bhsnl1x33l9v9kf1w7g811p52-nix-info
copying path '/nix/store/9k0h8l1bhsnl1x33l9v9kf1w7g811p52-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-39-generic, Ubuntu, 20.04 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(marcos): `"nixpkgs-20.03pre215304.244286efbc9"`
 - nixpkgs: `/home/marcos/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91889
