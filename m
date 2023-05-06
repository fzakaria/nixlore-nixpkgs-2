From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-alpha.11 -> 1.1.0-alpha.12
Date: Sat, 06 May 2023 16:50:30 +0000
Message-ID: <229309.c1537180264@nixpkgs.nixlore.dev>
In-Reply-To: <229309@nixpkgs.nixlore.dev>
References: <229309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229309#issuecomment-1537180264
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the remaining error is that there is that `kanidm-unix status` doesn't connect to the daemon correctly. When setting `RUST_LOG=trace`, one can see that the problem is some cryptic serde_json deserialization error, so it might be not so trivial.
```
vm-test-run-kanidm> (finished: waiting for unit kanidm-unixd.service, in 0.21 seconds)
vm-test-run-kanidm> client: must succeed: kanidm-unix status
vm-test-run-kanidm> (finished: must succeed: kanidm-unix status, in 0.18 seconds)
vm-test-run-kanidm> 2023-05-06T16:47:43.788897Z ERROR kanidm_unix: Error: unexpected response -> Error
vm-test-run-kanidm> client: must succeed: kanidm-unix status | grep working!
vm-test-run-kanidm> client: output:
vm-test-run-kanidm> cleanup
vm-test-run-kanidm> kill machine (pid 6)
vm-test-run-kanidm> client # qemu-kvm: terminating on signal 15 from pid 4 (/nix/store/6jx4nc20v3cfphlbypqid30q41i5vh5x-python3-3.10.11/bin/python3.10)
vm-test-run-kanidm> kill machine (pid 17)
vm-test-run-kanidm> server # qemu-kvm: terminating on signal 15 from pid 4 (/nix/store/6jx4nc20v3cfphlbypqid30q41i5vh5x-python3-3.10.11/bin/python3.10)
vm-test-run-kanidm> (finished: cleanup, in 0.18 seconds)
vm-test-run-kanidm> Traceback (most recent call last):
vm-test-run-kanidm>   File "/nix/store/iadsrhgccynfpn96qsn9yq9hrplckhjp-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
vm-test-run-kanidm>     sys.exit(main())
vm-test-run-kanidm>   File "/nix/store/iadsrhgccynfpn96qsn9yq9hrplckhjp-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/__init__.py", line 112, in main
vm-test-run-kanidm>     driver.run_tests()
vm-test-run-kanidm>   File "/nix/store/iadsrhgccynfpn96qsn9yq9hrplckhjp-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 142, in run_tests
vm-test-run-kanidm>     self.test_script()
vm-test-run-kanidm>   File "/nix/store/iadsrhgccynfpn96qsn9yq9hrplckhjp-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 138, in test_script
vm-test-run-kanidm>     exec(self.tests, symbols, None)
vm-test-run-kanidm>   File "<string>", line 20, in <module>
vm-test-run-kanidm>   File "/nix/store/iadsrhgccynfpn96qsn9yq9hrplckhjp-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 598, in succeed
vm-test-run-kanidm>     raise Exception(f"command `{command}` failed (exit code {status})")
vm-test-run-kanidm> Exception: command `kanidm-unix status | grep working!` failed (exit code 1)
vm-test-run-kanidm> kill vlan (pid 5)
```
Edit: Just reran the test with RUST_LOG=trace:
```
vm-test-run-kanidm> client: must succeed: RUST_LOG=trace kanidm-unix status
vm-test-run-kanidm> (finished: must succeed: RUST_LOG=trace kanidm-unix status, in 0.18 seconds)
vm-test-run-kanidm> 2023-05-06T16:54:04.594572Z TRACE kanidm_unix: Starting cache status tool ...
vm-test-run-kanidm> 2023-05-06T16:54:04.595638Z DEBUG kanidm_unix_common::unix_config: Attempting to load configuration from "/etc/kanidm/unixd"
vm-test-run-kanidm> 2023-05-06T16:54:04.596627Z DEBUG kanidm_unix_common::unix_config: Successfully opened configuration file "/etc/kanidm/unixd"
vm-test-run-kanidm> 2023-05-06T16:54:04.624405Z DEBUG kanidm_unix_common::client_sync: Filled 7 bytes, complete
vm-test-run-kanidm> 2023-05-06T16:54:04.625187Z ERROR kanidm_unix: Error: unexpected response -> Error
vm-test-run-kanidm> client: must succeed: kanidm-unix status | grep working!
```
Digged into the code a bit and I think this cryptic `unexpected response -> Error` must come from this line: https://github.com/kanidm/kanidm/blob/master/unix_integration/src/client_sync.rs#L93
