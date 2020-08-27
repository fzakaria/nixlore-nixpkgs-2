From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-compute-engine-oslogin: 20200507.00 -> 20200819.00
Date: Thu, 27 Aug 2020 10:11:11 +0000
Message-ID: <96323.c681856700@nixpkgs.nixlore.dev>
In-Reply-To: <96323@nixpkgs.nixlore.dev>
References: <96323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96323#issuecomment-681856700
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to fail:
```
client: output:
error:
server # [    7.738082] python[732]: 127.0.0.1 - - [27/Aug/2020 10:10:42] "GET /computeMetadata/v1/oslogin/users?username=mockadmin_nixos_org HTTP/1.1" 200 -
server # [    7.740245] systemd[1]: Stopped Name Service Cache Daemon.
server # [    7.741255] mkhomedir_helper[915]: PAM User unknown.
Traceback (most recent call last):
  File "/nix/store/yvccmvprvrds4dvahgy7ziava0bs2h38-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 897, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 38, in <module>
  File "/nix/store/yvccmvprvrds4dvahgy7ziava0bs2h38-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 421, in succeed
    raise Exception(
Exception: command `ssh mockadmin_nixos_org@server 'true'` failed (exit code 254)
cleaning up
killing client (pid 9)
killing server (pid 21)
(0.00 seconds)
builder for '/nix/store/iijda4ssi5rq745jrgdh8gsamapljyhh-vm-test-run-google-oslogin.drv' failed with exit code 1
error: build of '/nix/store/iijda4ssi5rq745jrgdh8gsamapljyhh-vm-test-run-google-oslogin.drv' failed
```
