From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vdirsyncer metasync fails copying displayname to local store
Date: Mon, 28 Sep 2020 14:31:54 +0000
Message-ID: <99015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99015
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running `vdirsyncer metasync` fails with the following error (once for each of the calendars being synced):
```
Copying displayname to xandikos_calendar_local/Travel
error: Unknown error occurred for xandikos_calendar/Travel: [Errno 2] No such file or directory: '~/.local/share/vdirsyncer/calendars/Travel/tmphakdn261'
error: Use `-vdebug` to see the full traceback.
```
**To Reproduce**
Steps to reproduce the behavior:
1. Setup `vdirsyncer` and point it at a CalDAV server that allows metadata sync.
2. Run `vdirsycer metasync`

**Expected behavior**
`vdirsyncer metasync` should not fail

**Additional context**
Output when using `vdirsyncer -vdebug metasync`
```
Metasyncing xandikos_calendar/Travel
debug: Key: displayname
debug: A:
debug: B: Travel
debug: S:
Copying displayname to xandikos_calendar_local/Travel
error: Unknown error occurred for xandikos_calendar/Travel: [Errno 2] No such file or directory: '~/.local/share/vdirsyncer/calendars/Travel/tmpxf8x6l1p'
error: Use `-vdebug` to see the full traceback.
debug:   File "/nix/store/y302fxqgprk0380j1jlwzcavzbzqs49p-python3.8-vdirsyncer-unstable-2018-08-05/lib/python3.8/site-packages/vdirsyncer/cli/tasks.py", line 134, in metasync_collection
debug:     metasync(
debug:   File "/nix/store/y302fxqgprk0380j1jlwzcavzbzqs49p-python3.8-vdirsyncer-unstable-2018-08-05/lib/python3.8/site-packages/vdirsyncer/metasync.py", line 58, in metasync
debug:     _b_to_a()
debug:   File "/nix/store/y302fxqgprk0380j1jlwzcavzbzqs49p-python3.8-vdirsyncer-unstable-2018-08-05/lib/python3.8/site-packages/vdirsyncer/metasync.py", line 25, in _b_to_a
debug:     storage_a.set_meta(key, b)
debug:   File "/nix/store/y302fxqgprk0380j1jlwzcavzbzqs49p-python3.8-vdirsyncer-unstable-2018-08-05/lib/python3.8/site-packages/vdirsyncer/storage/filesystem.py", line 69, in set_meta
debug:     with atomic_write(fpath, mode='wb', overwrite=True) as f:
debug:   File "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/lib/python3.8/contextlib.py", line 113, in __enter__
debug:     return next(self.gen)
debug:   File "/nix/store/8yd0h8z3x6dpq47lxj0wqm41acxyn29h-python3.8-atomicwrites-1.4.0/lib/python3.8/site-packages/atomicwrites/__init__.py", line 166, in _open
debug:     with get_fileobject(**self._open_kwargs) as f:
debug:   File "/nix/store/8yd0h8z3x6dpq47lxj0wqm41acxyn29h-python3.8-atomicwrites-1.4.0/lib/python3.8/site-packages/atomicwrites/__init__.py", line 183, in get_fileobject
debug:     descriptor, name = tempfile.mkstemp(suffix=suffix, prefix=prefix,
debug:   File "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/lib/python3.8/tempfile.py", line 332, in mkstemp
debug:     return _mkstemp_inner(dir, prefix, suffix, flags, output_type)
debug:   File "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/lib/python3.8/tempfile.py", line 250, in _mkstemp_inner
debug:     fd = _os.open(file, flags, 0o600)
```
**Notify maintainers**

@loewenheim

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.64, NixOS, 21.03pre244416.daaa0e33505 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre244416.daaa0e33505"`
 - channels(sumner): `"nixos-21.03pre244416.daaa0e33505, nixpkgs"`
 - nixpkgs: `/home/sumner/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - vdirsyncer
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99015
