From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: use QMP API to watch for VM state
Date: Mon, 15 Apr 2024 20:06:53 +0000
Message-ID: <257535.c2057713589@nixpkgs.nixlore.dev>
In-Reply-To: <257535@nixpkgs.nixlore.dev>
References: <257535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257535#issuecomment-2057713589
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I just arrived at this PR after brief confusion, so I'm going to leave this here for posterity.)

When qemu fails to run, e.g. because you specified fatally wrong `QEMU_OPTS`, then you might get a stack trace that will (on the surface) look like an error related to QMP. Look closer, and you'll realize that the problem occurs even earlier. Below, the root cause for being unable to connect to the QMP socket is the address resolution that failed earlier.

`$ QEMU_OPTS="-vnc example.invalid:1337,reverse=on" ./result/bin/nixos-test-driver`
<pre>
Finished at 21:55:29 after 0s
[...]
additionally exposed symbols:
    client, server,
    vlan1,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine
>>> start_all()
start all VMs
client: starting vm
mke2fs 1.47.0 (5-Feb-2023)
qemu-kvm: -vnc example.invalid:1337,reverse=on: address resolution failed for example.invalid:5500: Name or service not known
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/…-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 173, in start_all
    machine.start()
  File "/nix/store/…-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 1089, in start
    self.qmp_client = QMPSession.from_path(self.qmp_path)
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/…-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/qmp.py", line 50, in from_path
    return cls(sock)
           ^^^^^^^^^
  File "/nix/store/…-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/qmp.py", line 44, in __init__
    self.send("qmp_capabilities")
  File "/nix/store/…-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/qmp.py", line 98, in send
    return self._wait_for_new_result()
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/…-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/qmp.py", line 58, in _wait_for_new_result
    self.read_pending_messages()
  File "/nix/store/…-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/qmp.py", line 62, in read_pending_messages
    line = self.reader.readline()
           ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/…-python3-3.11.8/lib/python3.11/socket.py", line 706, in readinto
    return self._sock.recv_into(b)
           ^^^^^^^^^^^^^^^^^^^^^^^
ConnectionResetError: [Errno 104] Connection reset by peer
</pre>

Of course it'd be nice if the testing framework would abort directly after the qemu failure. I don't know and didn't check whether that's possible.
