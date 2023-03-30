From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SPSDK fix and Pynitrokey 0.4.31 -> 0.4.34
Date: Thu, 30 Mar 2023 00:03:51 +0000
Message-ID: <221656.r1364138320@nixpkgs.nixlore.dev>
In-Reply-To: <221656@nixpkgs.nixlore.dev>
References: <221656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221656#pullrequestreview-1364138320
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. I successfully used `nitropy` with a Nitrokey Pro and a Nitrokey 3 (with FW v1.3.0-alpha.20230320).

Nitrokey Pro
```console
$ ./results/pynitrokey/bin/nitropy pro list
Command line tool to interact with Nitrokey devices 0.4.34
:: 'Nitrokey Pro' keys:
Using env variable supplied path: /nix/store/yw3rjrq7wiladh6crzx8nafsyljykgrg-libnitrokey-3.8/lib
Nitrokey Pro-XXXX 1-9:1.0
```
Nitrokey 3
```console
$ ./results/pynitrokey/bin/nitropy nk3 test
Command line tool to interact with Nitrokey devices 0.4.34
Found 1 Nitrokey 3 device(s):
- Nitrokey 3 at /dev/hidraw0

Running tests for Nitrokey 3 at /dev/hidraw0

[1/4]	uuid     	UUID query              	SUCCESS  	XXX
[2/4]	version  	Firmware version query  	SUCCESS  	v1.3.0-alpha.20230320
[3/4]	status   	Device status           	SUCCESS  	Status(init_status=<InitStatus.0: 0>, ifs_blocks=42, efs_blocks=478)
Please press the touch button on the device ...
Please press the touch button on the device ...
[4/4]	fido2    	FIDO2                   	SUCCESS  	

4 tests, 4 successful, 0 skipped, 0 failed

Summary: 1 device(s) tested, 1 successful, 0 failed
```
 Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- pynitrokey
- pynitrokey.dist
- python310Packages.spsdk
- python310Packages.spsdk.dist
- python311Packages.spsdk
- python311Packages.spsdk.dist

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
