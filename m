From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dokuwiki: 2020-07-29 -> 2022-07-31
Date: Tue, 02 Aug 2022 13:46:21 +0000
Message-ID: <184827.c1202603350@nixpkgs.nixlore.dev>
In-Reply-To: <184827@nixpkgs.nixlore.dev>
References: <184827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184827#issuecomment-1202603350
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail with
```
dokuwiki_nginx: output: 
cleanup
kill machine (pid 8)
dokuwiki_caddy # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/bin/python3.10)
kill machine (pid 19)
dokuwiki_nginx # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/bin/python3.10)
(finished: cleanup, in 0.17 seconds)
Traceback (most recent call last):
  File "/nix/store/h2y28wijraw8hhmfzipkdvd6rj8mgiki-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/h2y28wijraw8hhmfzipkdvd6rj8mgiki-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/__init__.py", line 114, in main
    driver.run_tests()
  File "/nix/store/h2y28wijraw8hhmfzipkdvd6rj8mgiki-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 146, in run_tests
    self.test_script()
  File "/nix/store/h2y28wijraw8hhmfzipkdvd6rj8mgiki-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 142, in test_scri>
    exec(self.tests, symbols, None)
  File "<string>", line 17, in <module>
  File "/nix/store/h2y28wijraw8hhmfzipkdvd6rj8mgiki-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 598, in succeed
    raise Exception(
Exception: command `curl -sSfL 'http://site2.local/doku.php?do=login' | grep 'Login'` failed (exit code 1)
```
@_1000101 I might look into it later
