From: "layday" <layday@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 2x import slowdown in latest derivation of Python for macOS with nixpkgs-unstable
Date: Thu, 08 Apr 2021 12:55:50 +0000
Message-ID: <118810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118810
X-GitHub-Login: layday
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After updating nixpkgs (`nix-channel --update`), there was a noticeable start-up slowdown when invoking several different Python CLIs. Old Python derivation on top, new one on the bottom:

```
$ /nix/store/xf3244kbn36z04yw98mpgvvsgdcbz438-python3-3.8.8/bin/python -m venv venv && time venv/bin/pip 1&>0
________________________________________________________
Executed in  190.77 millis    fish           external
   usr time  161.01 millis   97.00 micros  160.91 millis
   sys time   25.12 millis  572.00 micros   24.55 millis
$ rm -rf venv
$ /nix/store/rakqkwxql1hsa16dphdfkdky8i9cib5v-python3-3.8.8/bin/python -m venv venv && time venv/bin/pip 1&>0
________________________________________________________
Executed in  509.46 millis    fish           external
   usr time  469.83 millis  100.00 micros  469.73 millis
   sys time   35.16 millis  762.00 micros   34.40 millis
```

Running `python -v` revealed that the Python from `rakqkwxql1hsa16dphdfkdky8i9cib5v` did not have and was unable to create PYC files, meaning that it was unable to compile the standard library. For example:

```
# code object from /nix/store/rakqkwxql1hsa16dphdfkdky8i9cib5v-python3-3.8.8/lib/python3.8/encodings/__init__.py
# could not create '/nix/store/rakqkwxql1hsa16dphdfkdky8i9cib5v-python3-3.8.8/lib/python3.8/encodings/__pycache__/__init__.cpython-38.pyc': PermissionError(13, 'Permission denied')
```

Whereas the older Python derivation had:

```
# /nix/store/xf3244kbn36z04yw98mpgvvsgdcbz438-python3-3.8.8/lib/python3.8/encodings/__pycache__/__init__.cpython-38.pyc matches /nix/store/xf3244kbn36z04yw98mpgvvsgdcbz438-python3-3.8.8/lib/python3.8/encodings/__init__.py
# code object from '/nix/store/xf3244kbn36z04yw98mpgvvsgdcbz438-python3-3.8.8/lib/python3.8/encodings/__pycache__/__init__.cpython-38.pyc'
```

I expect that this is what's causing the slowdown.  Please let me know if there's anything else I can do to help pinpoint the issue.

**To Reproduce**
As above.

**Notify maintainers**
@fridh

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(abc): `"nixpkgs-21.05pre281282.4cb48cc2562"`
 - nixpkgs: `/Users/abc/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118810
