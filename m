From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 2.1.61 -> 2.1.65
Date: Sat, 26 Aug 2023 20:33:52 +0000
Message-ID: <229480.c1694496903@nixpkgs.nixlore.dev>
In-Reply-To: <229480@nixpkgs.nixlore.dev>
References: <229480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229480#issuecomment-1694496903
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took awhile for staging-next to build, and at the time of this writing it's only [finished for aarch64-linux](https://hydra.nixos.org/build/232788270), but there does seem to be an error related to `wheel`:
```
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
  File "/nix/store/hzpbm0zkg61smdwpj42jmp2k5bansrdw-python3-3.10.12/lib/python3.10/zipfile.py", line 1312, in __exit__
    self.close()
  File "/nix/store/h8mzz6lkk0v83ck53541fpq7n7ngl1s1-python3.10-wheel-0.41.1/lib/python3.10/site-packages/wheel/wheelfile.py", line 195, in close
    self.writestr(self.record_path, data.getvalue())
  File "/build/source/python/write_wheel.py", line 18, in writestr
    raise ValueError("ZipInfo required")
ValueError: ZipInfo required
Exception ignored in: <function ZipFile.__del__ at 0xfffff7114e50>
Traceback (most recent call last):
  File "/nix/store/hzpbm0zkg61smdwpj42jmp2k5bansrdw-python3-3.10.12/lib/python3.10/zipfile.py", line 1821, in __del__
    self.close()
  File "/nix/store/h8mzz6lkk0v83ck53541fpq7n7ngl1s1-python3.10-wheel-0.41.1/lib/python3.10/site-packages/wheel/wheelfile.py", line 195, in close
    self.writestr(self.record_path, data.getvalue())
  File "/build/source/python/write_wheel.py", line 18, in writestr
    raise ValueError("ZipInfo required")
ValueError: ZipInfo required
```
