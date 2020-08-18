From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nar-serve: init at 0.3.0
Date: Tue, 18 Aug 2020 16:15:15 +0000
Message-ID: <95420.c675574934@nixpkgs.nixlore.dev>
In-Reply-To: <95420@nixpkgs.nixlore.dev>
References: <95420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95420#issuecomment-675574934
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A nixosTests.nar-serve
<snip>
server: must succeed: curl -o /bin/hello -sf http://localhost:8080/nix/store/ab1pfk338f6gzpglsirxhvji4g9w558i/bin/hello
server # [   18.692917] nar-serve[717]: 3 [ab1pfk338f6gzpglsirxhvji4g9w558i bin hello]
server # [   18.696662] nar-serve[717]: Fetching the narinfo: ab1pfk338f6gzpglsirxhvji4g9w558i.narinfo from: https://cache.nixos.org
server # [   18.711084] nar-serve[717]: [negroni] 2020-08-18T16:14:00Z | 500 |   36.709693ms | localhost:8080 | GET /nix/store/ab1pfk338f6gzpglsirxhvji4g9w558i/bin/hello
server: output: 
error: 
Traceback (most recent call last):
  File "/nix/store/hmali2zlviy4smsq3cpz527dn16jy9br-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 894, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 25, in <module>
  File "/nix/store/hmali2zlviy4smsq3cpz527dn16jy9br-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 421, in succeed
    raise Exception(
Exception: command `curl -o /bin/hello -sf http://localhost:8080/nix/store/ab1pfk338f6gzpglsirxhvji4g9w558i/bin/hello` failed (exit code 22)
cleaning up
killing server (pid 9)
(0.00 seconds)
error: --- Error ----------------------------------------------------------------------------------------- nix-build
error: --- Error --- nix-daemon
builder for '/nix/store/w63vq84p6aa97f50z37l40kqcfh9ryjd-vm-test-run-nar-serve.drv' failed with exit code 1; last 10 log lines:
<snip>
```
