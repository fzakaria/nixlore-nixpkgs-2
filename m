From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.snitun: tests fail when building under aarch64 qemu
Date: Thu, 29 Jun 2023 17:51:48 +0000
Message-ID: <240574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240574
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I'm on an x86 system and use qemu to rebuild the aarch64 package, some tests fail

### Steps To Reproduce
```
$ nix-build '<nixpkgs>' --argstr system aarch64-linux -A python3Packages.snitun --check
(...)
tests/server/test_run.py:329: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
snitun/server/run.py:171: in start
    worker = ServerWorker(self._fernet_keys, throttling=self._throttling)
snitun/server/worker.py:39: in __init__
    self._new: Queue = self._manager.Queue()
/nix/store/5l4hnhaag6fncb6cpjimw2svbjb6dxjn-python3-3.10.12/lib/python3.10/multiprocessing/managers.py:723: in temp
    token, exp = self._create(typeid, *args, **kwds)
/nix/store/5l4hnhaag6fncb6cpjimw2svbjb6dxjn-python3-3.10.12/lib/python3.10/multiprocessing/managers.py:606: in _create
    conn = self._Client(self._address, authkey=self._authkey)
/nix/store/5l4hnhaag6fncb6cpjimw2svbjb6dxjn-python3-3.10.12/lib/python3.10/multiprocessing/connection.py:508: in Client
    answer_challenge(c, authkey)
/nix/store/5l4hnhaag6fncb6cpjimw2svbjb6dxjn-python3-3.10.12/lib/python3.10/multiprocessing/connection.py:752: in answer_challenge
    message = connection.recv_bytes(256)         # reject large message
/nix/store/5l4hnhaag6fncb6cpjimw2svbjb6dxjn-python3-3.10.12/lib/python3.10/multiprocessing/connection.py:216: in recv_bytes
    buf = self._recv_bytes(maxlength)
/nix/store/5l4hnhaag6fncb6cpjimw2svbjb6dxjn-python3-3.10.12/lib/python3.10/multiprocessing/connection.py:414: in _recv_bytes
    buf = self._recv(4)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <multiprocessing.connection.Connection object at 0x5503c2e560>, size = 4
read = <built-in function read>

    def _recv(self, size, read=_read):
        buf = io.BytesIO()
        handle = self._handle
        remaining = size
        while remaining > 0:
            chunk = read(handle, remaining)
            n = len(chunk)
            if n == 0:
                if remaining == size:
>                   raise EOFError
E                   EOFError

/nix/store/5l4hnhaag6fncb6cpjimw2svbjb6dxjn-python3-3.10.12/lib/python3.10/multiprocessing/connection.py:383: EOFError
---------------------------- Captured stderr setup -----------------------------
DEBUG:asyncio:Using selector: EpollSelector
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:54 Using selector: EpollSelector
----------------------------- Captured stdout call -----------------------------
Bail out! ERROR:../plugins/core.c:222:qemu_plugin_vcpu_init_hook: assertion failed: (success)
Bail out! ERROR:../accel/tcg/cpu-exec.c:1028:cpu_exec_setjmp: assertion failed: (cpu == current_cpu)
----------------------------- Captured stderr call -----------------------------
INFO:snitun.server.run:Run SniTun with 2 worker
**
ERROR:../plugins/core.c:222:qemu_plugin_vcpu_init_hook: assertion failed: (success)
**
ERROR:../accel/tcg/cpu-exec.c:1028:cpu_exec_setjmp: assertion failed: (cpu == current_cpu)
------------------------------ Captured log call -------------------------------
INFO     snitun.server.run:run.py:169 Run SniTun with 2 worker
--------------------------- Captured stderr teardown ---------------------------
DEBUG:asyncio:Using selector: EpollSelector
---------------------------- Captured log teardown -----------------------------
DEBUG    asyncio:selector_events.py:54 Using selector: EpollSelector
```
Notably:
```
Bail out! ERROR:../plugins/core.c:222:qemu_plugin_vcpu_init_hook: assertion failed: (success)
Bail out! ERROR:../accel/tcg/cpu-exec.c:1028:cpu_exec_setjmp: assertion failed: (cpu == current_cpu)
```
### Expected behavior
Build ;)

### Notify maintainers

/cc @Scriptkiddi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240574
