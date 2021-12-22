From: "dnadlinger" <dnadlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python310.pkgs.isodate tests fail, breaks e.g jupyterlab
Date: Wed, 22 Dec 2021 01:38:16 +0000
Message-ID: <151664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151664
X-GitHub-Login: dnadlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build nixpkgs#python310.pkgs.isodate
error: builder for '/nix/store/4lcg6j16b60k9jz97cvih0pmyr763kdj-python3.10-isodate-0.6.0.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/nix/store/y5l4cw7w36m9j7z26ld19yawc8gj8pg9-python3.10-isodate-0.6.0/lib/python3.10/site-packages/isodate/duration.py", line 320, in totimedelta
       >     return (start + self) - start
       >   File "/nix/store/y5l4cw7w36m9j7z26ld19yawc8gj8pg9-python3.10-isodate-0.6.0/lib/python3.10/site-packages/isodate/duration.py", line 183, in __add__
       >     newdt = other.replace(year=newyear, month=newmonth, day=newday)
       > TypeError: 'decimal.Decimal' object cannot be interpreted as an integer
       >
       > ----------------------------------------------------------------------
       > Ran 278 tests in 0.010s
       >
       > FAILED (errors=45)
       For full logs, run 'nix log /nix/store/4lcg6j16b60k9jz97cvih0pmyr763kdj-python3.10-isodate-0.6.0.drv'.
```

This occurs on (at least) both aarch64-darwin and x86_64-darwin.

### Metadata
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5.0`
 - channels(dpn): `""`
 - channels(root): `"nixpkgs-22.05pre338661.3c52ea8c921"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151664
