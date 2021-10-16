From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mailman does not build on unstable
Date: Sat, 16 Oct 2021 12:27:31 +0000
Message-ID: <141870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141870
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Right now mailman does not seem to build on unstable, returning the following error:
```
Processing ./mailman-3.3.4-py3-none-any.whl
Requirement already satisfied: flufl.i18n>=2.0 in /nix/store/4almz4llf9j60c0lhnb099jw5ws36s0k-python3.9-flufl.i18n-3.1.5/lib/python3.9/site-packages (from mailman==3.3.4) (3.1.5)
Requirement already satisfied: click>=7.0.0 in /nix/store/flpj82wfqpzzbvhpbakk1gksw6hziw1q-python3.9-click-8.0.1/lib/python3.9/site-packages (from mailman==3.3.4) (8.0.1)
Requirement already satisfied: passlib in /nix/store/9yf230r2vii2d1ji2vdv75mfphr622jp-python3.9-passlib-1.7.4/lib/python3.9/site-packages (from mailman==3.3.4) (1.7.4)
Requirement already satisfied: zope.configuration in /nix/store/hql3bw39fsrc20dp5sb8hahz47d5ccl8-python3.9-zope.configuration-4.4.0/lib/python3.9/site-packages (from mailman==3.3.4) (4.4.0)
Requirement already satisfied: authheaders>=0.9.2 in /nix/store/m0rf6qy3y68kmml96qdghmgmixnmjh9i-python3.9-authheaders-0.13.0/lib/python3.9/site-packages (from mailman==3.3.4) (0.13.0)
Requirement already satisfied: importlib-resources>=1.1.0 in /nix/store/a3q2bpimfdb0jvja0nc8lcpynjs2s23a-python3.9-importlib-resources-5.2.2/lib/python3.9/site-packages (from mailman==3.3.4) (5.2.2)
Requirement already satisfied: python-dateutil>=2.0 in /nix/store/cimby52ywn33nrdwa5cynsfbqnhqwp40-python3.9-python-dateutil-2.8.2/lib/python3.9/site-packages (from mailman==3.3.4) (2.8.2)
Requirement already satisfied: lazr.config in /nix/store/qbvi29l80dwqcdkr8l4dq9daxy1fdbpc-python3.9-lazr.config-2.2.3/lib/python3.9/site-packages (from mailman==3.3.4) (2.2.3)
Requirement already satisfied: zope.interface>=5.0 in /nix/store/c3p7l8r2wrpxkgpjazyf0j1rvyx54c1l-python3.9-zope.interface-5.4.0/lib/python3.9/site-packages (from mailman==3.3.4) (5.4.0)
Requirement already satisfied: gunicorn in /nix/store/jc0gq13781xsdkc12db7kdz8nsjgcick-python3.9-gunicorn-20.1.0/lib/python3.9/site-packages (from mailman==3.3.4) (20.1.0)
Requirement already satisfied: falcon>1.0.0 in /nix/store/2sfxnnldcca02rv96yxlpr2r4jhmjz2z-python3.9-falcon-2.0.0/lib/python3.9/site-packages (from mailman==3.3.4) (2.0.0)
Requirement already satisfied: alembic in /nix/store/g0s67cri0fjs7m9xza1ff2ncdzx325ay-python3.9-alembic-1.7.1/lib/python3.9/site-packages (from mailman==3.3.4) (1.7.1)
ERROR: Could not find a version that satisfies the requirement sqlalchemy<1.4,>=1.2.3 (from mailman) (from versions: none)
ERROR: No matching distribution found for sqlalchemy<1.4,>=1.2.3
error: builder for '/nix/store/659bmdnmpi1s2vnydv0yp4lkagrmgrng-python3.9-mailman-3.3.4.drv' failed with exit code 1;
       last 10 log lines:
       > Requirement already satisfied: authheaders>=0.9.2 in /nix/store/m0rf6qy3y68kmml96qdghmgmixnmjh9i-python3.9-authheaders-0.13.0/lib/python3.9/site-packages (from mailman==3.3.4) (0.13.0)
       > Requirement already satisfied: importlib-resources>=1.1.0 in /nix/store/a3q2bpimfdb0jvja0nc8lcpynjs2s23a-python3.9-importlib-resources-5.2.2/lib/python3.9/site-packages (from mailman==3.3.4) (5.2.2)
       > Requirement already satisfied: python-dateutil>=2.0 in /nix/store/cimby52ywn33nrdwa5cynsfbqnhqwp40-python3.9-python-dateutil-2.8.2/lib/python3.9/site-packages (from mailman==3.3.4) (2.8.2)
       > Requirement already satisfied: lazr.config in /nix/store/qbvi29l80dwqcdkr8l4dq9daxy1fdbpc-python3.9-lazr.config-2.2.3/lib/python3.9/site-packages (from mailman==3.3.4) (2.2.3)
       > Requirement already satisfied: zope.interface>=5.0 in /nix/store/c3p7l8r2wrpxkgpjazyf0j1rvyx54c1l-python3.9-zope.interface-5.4.0/lib/python3.9/site-packages (from mailman==3.3.4) (5.4.0)
       > Requirement already satisfied: gunicorn in /nix/store/jc0gq13781xsdkc12db7kdz8nsjgcick-python3.9-gunicorn-20.1.0/lib/python3.9/site-packages (from mailman==3.3.4) (20.1.0)
       > Requirement already satisfied: falcon>1.0.0 in /nix/store/2sfxnnldcca02rv96yxlpr2r4jhmjz2z-python3.9-falcon-2.0.0/lib/python3.9/site-packages (from mailman==3.3.4) (2.0.0)
       > Requirement already satisfied: alembic in /nix/store/g0s67cri0fjs7m9xza1ff2ncdzx325ay-python3.9-alembic-1.7.1/lib/python3.9/site-packages (from mailman==3.3.4) (1.7.1)
       > ERROR: Could not find a version that satisfies the requirement sqlalchemy<1.4,>=1.2.3 (from mailman) (from versions: none)
       > ERROR: No matching distribution found for sqlalchemy<1.4,>=1.2.3
       For full logs, run 'nix log /nix/store/659bmdnmpi1s2vnydv0yp4lkagrmgrng-python3.9-mailman-3.3.4.drv'.
error: 1 dependencies of derivation '/nix/store/flpw7pkapq8pwv9qkdah071smsqywvhi-python3.9-mailman-3.3.4-wrapped.drv' failed to build
```
### Steps To Reproduce
```
nix-build '<nixpkgs>' -A mailman
```
### Expected behavior

`mailman` should build.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.51, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `""`
 - nixpkgs: `/run/current-system/nixpkgs`
```
Commit is based on 2cf9db0e3d45b9d00f16f2836cb1297bcadc475e

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: mailman
# a list of nixos modules affected by the problem
module: mailman
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141870
