From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hwi: 1.2.1 -> 2.0.0
Date: Wed, 17 Mar 2021 14:21:48 +0000
Message-ID: <116598.r614367097@nixpkgs.nixlore.dev>
In-Reply-To: <116598@nixpkgs.nixlore.dev>
References: <116598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116598#pullrequestreview-614367097
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116598#issuecomment-801112297)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116598]$ ./results/hwi/bin/hwi -h
usage: hwi [-h] [--device-path DEVICE_PATH] [--device-type DEVICE_TYPE] [--password PASSWORD] [--stdinpass] [--chain {main,test,regtest,signet}] [--debug] [--fingerprint FINGERPRINT] [--version] [--stdin] [--interactive] [--expert]
           {enumerate,getmasterxpub,signtx,getxpub,signmessage,getkeypool,getdescriptors,displayaddress,setup,wipe,restore,backup,promptpin,togglepassphrase,sendpin,installudevrules} ...

Hardware Wallet Interface, version 2.0.0.
Access and send commands to a hardware wallet device. Responses are in JSON format.
[...]
ew/pr-116598/results/python39Packages.hwi/lib/python3.9/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from hwilib import hwwclient
>>> device = hwwclient.HardwareWalletClient(path, password, expert)
>>> device = hwwclient.HardwareWalletClient("", "", True)      
>>> device.fingerprint
>>> print(device.fingerprint)
None
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
