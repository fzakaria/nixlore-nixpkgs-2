From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: use QMP API to watch for VM state
Date: Fri, 29 Sep 2023 02:47:10 +0000
Message-ID: <257535.rc1340843340@nixpkgs.nixlore.dev>
In-Reply-To: <257535.rc1338192565@nixpkgs.nixlore.dev>
References: <257535@nixpkgs.nixlore.dev> <257535.rc1338192565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257535#discussion_r1340843340
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -1083,15 +1094,18 @@ def create_socket(path: Path) -> socket.socket:
>  
>          monitor_socket = create_socket(clear(self.monitor_path))
>          shell_socket = create_socket(clear(self.shell_path))
> +        self.qmp_client = QMPClient(self.name)

@Mic92 Meh… I think we could have used the QMP async API by putting it in a second thread for the loop and still schedule stuff on that event loop.

With this sync version, there's no automatic queueing of events, you have to call `events` yourself and accumulate the event one by one, while it's not obvious to me what kind of UX we want in the test driver with such an API (5 AM here…), problem starts when
```
> machine # Cold-resetting the system now!
       > (finished: cleanup, in 0.03 seconds)
       > Traceback (most recent call last):
       >   File "/nix/store/06cfpx6c775i33nx8x2p5a6l4wqr537n-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
       >     sys.exit(main())
       >   File "/nix/store/06cfpx6c775i33nx8x2p5a6l4wqr537n-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/__init__.py", line 118, in main
       >     driver.run_tests()
       >   File "/nix/store/06cfpx6c775i33nx8x2p5a6l4wqr537n-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 147, in run_tests
       >     self.test_script()
       >   File "/nix/store/06cfpx6c775i33nx8x2p5a6l4wqr537n-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 143, in test_script
       >     exec(self.tests, symbols, None)
       >   File "<string>", line 8, in <module>
       >   File "/nix/store/06cfpx6c775i33nx8x2p5a6l4wqr537n-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/qmp.py", line 51, in events
       >     res = self._readmsg()
       >   File "/nix/store/06cfpx6c775i33nx8x2p5a6l4wqr537n-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/qmp.py", line 29, in _readmsg
       >     return json.loads(line)
       >   File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/json/__init__.py", line 346, in loads
       >     return _default_decoder.decode(s)
       >   File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/json/decoder.py", line 337, in decode
       >     obj, end = self.raw_decode(s, idx=_w(s, 0).end())
       >   File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/json/decoder.py", line 355, in raw_decode
       >     raise JSONDecodeError("Expecting value", s, err.value) from None
       > json.decoder.JSONDecodeError: Expecting value: line 1 column 1 (char 0)
```
happens, which seems to indicate that the reader is not blocking for data and more annoyingly, we probably need a non-blocking version of `events()` and thus `readmsg` because we would like to measure things like timeouts.

Or `events` needs a timeout parameter.

Either case, this code requires more work to be usable in the test driver.
