From: "dryya" <dryya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: anki 2.1.61
Date: Mon, 28 Aug 2023 18:51:02 +0000
Message-ID: <252025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252025
X-GitHub-Login: dryya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build the `anki` package on nixos-unstable a999c1c

### Build log

https://gist.github.com/dryya/0079e71b06793e62074b9f40412c177c

Edited to add relevant part, since gist is extremely long:
```

    Finished dev [unoptimized + debuginfo] target(s) in 46.71s
     Running `out/rust/debug/configure`
^M[0/69; 1 active; 0.062s] build:configure^M[0/69; 2 active; 0.063s] pyenv^M[0/69; 3 active; 0.064s] ftl:repo:core^M[0/69; 4 active; 0.065s] node_modules^M[0/69; 5 active; 0.066s] qt/aqt:py.typed^M[0/69; 6 active; 0.068s] qt/aqt:data/web/>
FAILED: /build/source/out/wheels/aqt-2.1.61-py3-none-any.whl 
/build/source/out/rust/debug/runner run /build/source/out/pyenv/bin/python python/write_wheel.py qt/aqt /build/source/out/qt/_aqt /build/source/out/wheels/aqt-2.1.61-py3-none-any.whl
Command failed: 

Traceback (most recent call last):
  File "/build/source/python/write_wheel.py", line 189, in <module>
    write_wheel(
  File "/build/source/python/write_wheel.py", line 80, in write_wheel
    return write_wheel_file(
  File "/build/source/python/write_wheel.py", line 46, in write_wheel_file
    with ReproducibleWheelFile(filename, "w") as wheel:
  File "/nix/store/pkj7cgmz66assy7l18zc7j992npb41nx-python3-3.10.12/lib/python3.10/zipfile.py", line 1312, in __exit__
    self.close()
  File "/nix/store/smfg2vy1f3c81m2jni503gb5kigq1hcl-python3.10-wheel-0.41.1/lib/python3.10/site-packages/wheel/wheelfile.py", line 195, in close
    self.writestr(self.record_path, data.getvalue())
  File "/build/source/python/write_wheel.py", line 18, in writestr
    raise ValueError("ZipInfo required")
ValueError: ZipInfo required
Exception ignored in: <function ZipFile.__del__ at 0x7ffff72c4e50>
Traceback (most recent call last):
  File "/nix/store/pkj7cgmz66assy7l18zc7j992npb41nx-python3-3.10.12/lib/python3.10/zipfile.py", line 1821, in __del__
    self.close()
  File "/nix/store/smfg2vy1f3c81m2jni503gb5kigq1hcl-python3.10-wheel-0.41.1/lib/python3.10/site-packages/wheel/wheelfile.py", line 195, in close
    self.writestr(self.record_path, data.getvalue())
  File "/build/source/python/write_wheel.py", line 18, in writestr
    raise ValueError("ZipInfo required")
ValueError: ZipInfo required

^M[67/69; 1 active; 318.889s] pylib/rsbridge
ninja: build stopped: subcommand failed.

Build failed.
```
### Notify maintainers

@oxij @euank

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.4.12, NixOS, 23.11 (Tapir), 23.11.20230827.cf2004a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(user): `""`
 - nixpkgs: `/nix/store/wr9zk0l6xw1bi0zjrrsj998b5wgykyz5-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252025
