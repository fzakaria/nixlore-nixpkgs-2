From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nicotine-plus fail at start
Date: Thu, 15 Dec 2022 21:19:40 +0000
Message-ID: <206303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206303
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
At start, Nicotine+ fails with the following error message:
```python
Nicotine+ Version: 3.2.6
GTK Version: 3.24.34
Python Version: 3.10.8 (main, Oct 11 2022, 11:35:05) [GCC 11.3.0]

Type: <class 'BrokenPipeError'>
Value: [Errno 32] Broken pipe
Traceback:   File "/nix/store/ax1br9c00lm3xjqmfwrm9inqr8xdhyb5-nicotine-plus-3.2.6/lib/python3.10/site-packages/pynicotine/gtkgui/application.py", line 110, in on_activate
    self.core.start(ui_callback=self.frame, network_callback=self.network_callback)
  File "/nix/store/ax1br9c00lm3xjqmfwrm9inqr8xdhyb5-nicotine-plus-3.2.6/lib/python3.10/site-packages/pynicotine/pynicotine.py", line 132, in start
    self.shares = Shares(self, config, self.queue, self.network_callback, ui_callback)
  File "/nix/store/ax1br9c00lm3xjqmfwrm9inqr8xdhyb5-nicotine-plus-3.2.6/lib/python3.10/site-packages/pynicotine/shares.py", line 510, in __init__
    self.init_shares()
  File "/nix/store/ax1br9c00lm3xjqmfwrm9inqr8xdhyb5-nicotine-plus-3.2.6/lib/python3.10/site-packages/pynicotine/shares.py", line 519, in init_shares
    self.rescan_shares(init=True, rescan=rescan_startup)
  File "/nix/store/ax1br9c00lm3xjqmfwrm9inqr8xdhyb5-nicotine-plus-3.2.6/lib/python3.10/site-packages/pynicotine/shares.py", line 830, in rescan_shares
    scanner.start()
  File "/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10/multiprocessing/process.py", line 121, in start
    self._popen = self._Popen(self)
  File "/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10/multiprocessing/context.py", line 224, in _Popen
    return _default_context.get_context().Process._Popen(process_obj)
  File "/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10/multiprocessing/context.py", line 288, in _Popen
    return Popen(process_obj)
  File "/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10/multiprocessing/popen_spawn_posix.py", line 32, in __init__
    super().__init__(process_obj)
  File "/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10/multiprocessing/popen_fork.py", line 16, in __init__
    util._flush_std_streams()
  File "/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10/multiprocessing/util.py", line 435, in _flush_std_streams
    sys.stdout.flush()
```
I'm using sway 1.7 on nixos-22.11

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nicotine`

### Expected behavior
Nicotine doesn't crash

### Additional context
Issue opened here: https://github.com/nicotine-plus/nicotine-plus/issues/2282

### Notify maintainers
@ehmry @klntsky

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.157, NixOS, 22.11 (Raccoon), 22.11.632.e169cf5b3b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - channels(ao): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206303
