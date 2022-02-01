From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.zarr: Illegal instruction
Date: Tue, 01 Feb 2022 11:19:02 +0000
Message-ID: <157674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157674
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now it [failed](https://hydra.nixos.org/build/165846474) tests, probably because of getting scheduled on a bit older machine than usually.
Log may get overwritten if restarted on Hydra, so here's the relevant part:
<pre>
running install tests
============================= test session starts ==============================
platform linux -- Python 3.10.1, pytest-6.2.5, py-1.11.0, pluggy-1.0.0
rootdir: /build/zarr-2.10.3, configfile: pytest.ini
collecting ... Fatal Python error: Illegal instruction

Current thread 0x00007ffff77d8440 (most recent call first):
  File "<frozen importlib._bootstrap>", line 241 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 1184 in exec_module
  File "<frozen importlib._bootstrap>", line 688 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1006 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1027 in _find_and_load
  File "/nix/store/icv204idxppknvjbpwrfqqymxbdhfqkv-python3.10-numcodecs-0.9.1/lib/python3.10/site-packages/numcodecs/shuffle.py", line 4 in <module>
  File "<frozen importlib._bootstrap>", line 241 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 883 in exec_module
  File "<frozen importlib._bootstrap>", line 688 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1006 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1027 in _find_and_load
  File "/nix/store/icv204idxppknvjbpwrfqqymxbdhfqkv-python3.10-numcodecs-0.9.1/lib/python3.10/site-packages/numcodecs/__init__.py", line 100 in <module>
  File "<frozen importlib._bootstrap>", line 241 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 883 in exec_module
  File "<frozen importlib._bootstrap>", line 688 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1006 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1027 in _find_and_load
  File "/build/zarr-2.10.3/zarr/codecs.py", line 2 in <module>
  File "<frozen importlib._bootstrap>", line 241 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 883 in exec_module
  File "<frozen importlib._bootstrap>", line 688 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1006 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1027 in _find_and_load
  File "/build/zarr-2.10.3/zarr/__init__.py", line 2 in <module>
  File "<frozen importlib._bootstrap>", line 241 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 883 in exec_module
  File "<frozen importlib._bootstrap>", line 688 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1006 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1027 in _find_and_load
  File "<frozen importlib._bootstrap>", line 1050 in _gcd_import
  File "<frozen importlib._bootstrap>", line 241 in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 992 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1027 in _find_and_load
  File "<frozen importlib._bootstrap>", line 1050 in _gcd_import
  File "<frozen importlib._bootstrap>", line 241 in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 992 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1027 in _find_and_load
  File "<frozen importlib._bootstrap>", line 1050 in _gcd_import
  File "/nix/store/fi0f5rz33byvsqlzs5hcc6l25scdlg42-python3-3.10.1/lib/python3.10/importlib/__init__.py", line 126 in import_module
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/pathlib.py", line 524 in import_path
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/config/__init__.py", line 570 in _importconftest
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/config/__init__.py", line 536 in _getconftestmodules
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/main.py", line 519 in gethookproxy
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/main.py", line 551 in _collectfile
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/main.py", line 702 in collect
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/runner.py", line 341 in <lambda>
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/runner.py", line 311 in from_call
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/runner.py", line 341 in pytest_make_collect_report
  File "/nix/store/94g90xjsfq8pk8wh67v388nw3m07bp2f-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/94g90xjsfq8pk8wh67v388nw3m07bp2f-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/94g90xjsfq8pk8wh67v388nw3m07bp2f-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/runner.py", line 458 in collect_one_node
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/main.py", line 620 in perform_collect
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/main.py", line 333 in pytest_collection
  File "/nix/store/94g90xjsfq8pk8wh67v388nw3m07bp2f-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/94g90xjsfq8pk8wh67v388nw3m07bp2f-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/94g90xjsfq8pk8wh67v388nw3m07bp2f-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/main.py", line 322 in _main
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/main.py", line 269 in wrap_session
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/main.py", line 316 in pytest_cmdline_main
  File "/nix/store/94g90xjsfq8pk8wh67v388nw3m07bp2f-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/94g90xjsfq8pk8wh67v388nw3m07bp2f-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/94g90xjsfq8pk8wh67v388nw3m07bp2f-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/config/__init__.py", line 162 in main
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/config/__init__.py", line 185 in console_main
  File "/nix/store/kq60a6md5pm6sgyzlvqxhqxll7g6hdrj-python3.10-pytest-6.2.5/bin/.pytest-wrapped", line 9 in <module>

Extension modules: numpy.core._multiarray_umath, numpy.core._multiarray_tests, numpy.linalg.lapack_lite, numpy.linalg._umath_linalg, numpy.fft._pocketfft_internal, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._mt19937, numpy.random.mtrand, numpy.random._philox, numpy.random._pcg64, numpy.random._sfc64, numpy.random._generator, numcodecs.compat_ext, numcodecs.blosc, numcodecs.zstd, numcodecs.lz4, numcodecs._shuffle (total: 19)
/nix/store/vhdfrizjvb4p58wkidl8hmn5gnp9zbxv-stdenv-linux/setup: line 1352:   121 Illegal instruction     (core dumped) pytest
builder for '/nix/store/2pr9j3b2fzkbfmjglbsyr8anxmc2h0v6-python3.10-zarr-2.10.3.drv' failed with exit code 132
</pre>

This looks somewhat similar to https://github.com/NixOS/nixpkgs/issues/115425 but the CPU in question here is not _that_ old (Ivy Bridge, i.e. arch < 10 years):
> flags           : fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush dts acpi mmx fxsr sse sse2 ss ht tm pbe syscall nx rdtscp lm constant_tsc arch_perfmon pebs bts rep_good nopl xtopology nonstop_tsc cpuid aperfmperf pni pclmulqdq dtes64 monitor ds_cpl vmx smx est tm2 ssse3 cx16 xtpr pdcm pcid sse4_1 sse4_2 x2apic popcnt tsc_deadline_timer aes xsave avx f16c rdrand lahf_lm cpuid_fault epb pti tpr_shadow vnmi flexpriority ept vpid fsgsbase smep erms xsaveopt dtherm ida arat pln pts

### Notify maintainers
@costrouc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157674
