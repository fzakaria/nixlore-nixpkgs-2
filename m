From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_24: 1.24.10+k3s1 -> 1.24.12+k3s1
Date: Mon, 10 Apr 2023 13:16:11 +0000
Message-ID: <225562.c1501804651@nixpkgs.nixlore.dev>
In-Reply-To: <225562@nixpkgs.nixlore.dev>
References: <225562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225562#issuecomment-1501804651
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's a shared binary cache for ofborg on PRs: https://github.com/NixOS/ofborg/issues/68

I'm able to get it to build locally, but I run into a test failure for this change.

On master, tests pass, but on this PR, I get a failure:
```
$ nix build '.#k3s_1_24.tests.single-node'
error: builder for '/nix/store/zqy2a9c1jf1n28vjsja7vvyx346zmqpf-vm-test-run-k3s-1.24.12+k3s1-single-node.drv' failed with exit code 1;
       last 10 log lines:
       >     driver.run_tests()
       >   File "/nix/store/lm0dq5j8wa6dr8db5y8cpn1kfz0iiwqr-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 142, in run_tests
       >     self.test_script()
       >   File "/nix/store/lm0dq5j8wa6dr8db5y8cpn1kfz0iiwqr-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 138, in test_script
       >     exec(self.tests, symbols, None)
       >   File "<string>", line 14, in <module>
       >   File "/nix/store/lm0dq5j8wa6dr8db5y8cpn1kfz0iiwqr-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 598, in succeed
       >     raise Exception(f"command `{command}` failed (exit code {status})")
       > Exception: command `k3s kubectl wait --for 'condition=Ready' pod/test` failed (exit code 1)
       > kill vlan (pid 7)
       For full logs, run 'nix log /nix/store/zqy2a9c1jf1n28vjsja7vvyx346zmqpf-vm-test-run-k3s-1.24.12+k3s1-single-node.drv'.
```
Looking at the logs, it seems to be waiting for the node to show up. The failure is it waiting on the pod to run with the below being repeated:
```
machine # [   59.570226] k3s[920]: time="2023-04-10T13:10:24Z" level=info msg="Waiting for containerd startup: rpc error: code = Unimplemented desc = unknown service runtime.v1.RuntimeService"
machine # [   59.705364] k3s[920]: time="2023-04-10T13:10:24Z" level=info msg="Waiting for control-plane node machine startup: nodes \"machine\" not found"
machine # error: timed out waiting for the condition on pods/test
```
I can investigate the failure more later this week hopefully
