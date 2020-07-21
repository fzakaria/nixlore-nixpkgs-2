From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: csvkit package's csvsql is broken
Date: Tue, 21 Jul 2020 14:56:43 +0000
Message-ID: <93594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93594
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

If you install `csvkit`, and use `csvsql --help` it complains:
```
Traceback (most recent call last):
  File "/nix/store/dpaa7h0l82xd0abm0n6wg5giml8rmaya-csvkit-1.0.4/bin/.csvsql-wrapped", line 6, in <module>
    from csvkit.utilities.csvsql import launch_new_instance
  File "/nix/store/dpaa7h0l82xd0abm0n6wg5giml8rmaya-csvkit-1.0.4/lib/python3.7/site-packages/csvkit/utilities/csvsql.py", line 5, in <module>
    from pkg_resources import iter_entry_points
ModuleNotFoundError: No module named 'pkg_resources'
```
Recommend adding `setuptools` as a build input to the package so it can import `pkg_resources`.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.128, Matrix Central, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93594
