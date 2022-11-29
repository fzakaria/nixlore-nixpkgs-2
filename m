From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [22.11] hypnotix: Fix launching with mpv 0.35.0
Date: Tue, 29 Nov 2022 06:55:27 +0000
Message-ID: <203563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203563
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picked from #201328 commit f0c5278e99749866c47a78cdb1c695d55fdabc89.

Fix launching with mpv 0.35.0 (ubuntu 22.04 doesn't have libmpv.so.2)

###### Description of changes
```
Traceback (most recent call last):
  File "/nix/store/dlv4a0gbgc7vbcg5jxpy6hkgm97xx7l0-hypnotix-2.9/lib/hypnotix/hypnotix.py", line 25, in <module>
    import mpv
  File "/nix/store/dlv4a0gbgc7vbcg5jxpy6hkgm97xx7l0-hypnotix-2.9/lib/hypnotix/mpv.py", line 526, in <module>
    _handle_func('mpv_detach_destroy',          [],                                         None, errcheck=None)
  File "/nix/store/dlv4a0gbgc7vbcg5jxpy6hkgm97xx7l0-hypnotix-2.9/lib/hypnotix/mpv.py", line 473, in _handle_func
    func = getattr(backend, name)
  File "/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10/ctypes/__init__.py", line 387, in __getattr__
    func = self.__getitem__(name)
  File "/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10/ctypes/__init__.py", line 392, in __getitem__
    func = self._FuncPtr((name_or_ordinal, self))
AttributeError: /nix/store/6wb0c9kkb758j10nakwhnb4k59l0aqsj-mpv-with-scripts-0.35.0/lib/libmpv.so: undefined symbol: mpv_detach_destroy
```
###### Things done

![](https://user-images.githubusercontent.com/20080233/204460131-1c22b477-8001-4b7f-bcd9-149f19431f1c.png)

- [x] Launches and TY plays.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203563
base-commit: 8ae45014c4003d3c8ca5419742e0172d25af384c
