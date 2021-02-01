From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blflash: init at 0.3.2
Date: Mon, 01 Feb 2021 19:53:40 +0000
Message-ID: <111602.c771115576@nixpkgs.nixlore.dev>
In-Reply-To: <111602@nixpkgs.nixlore.dev>
References: <111602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111602#issuecomment-771115576
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting PineCone Jumper (IO 8) to the H Position
- [x] dump flash
```
./result/bin/blflash dump bl602 --port /dev/ttyUSB3
[INFO  blflash::flasher] Start connection...
[TRACE blflash::flasher] 5ms send count 55
[TRACE blflash::flasher] handshake sent elapsed 433.618µs
[INFO  blflash::flasher] Connection Succeed
[INFO  blflash] Bootrom version: 1
[TRACE blflash] Boot info: BootInfo { len: 14, bootrom_version: 1, otp_info: [0, 0, 0, 0, 3, 0, 0, 0, 4c, d1, 15, 42, e8, b4, 1c, 0] }
[INFO  blflash::flasher] Sending eflash_loader...
[INFO  blflash::flasher] Finished 2.579946987s 11.08KB/s
[TRACE blflash::flasher] 5ms send count 500
[TRACE blflash::flasher] handshake sent elapsed 5.257546ms
[INFO  blflash::flasher] Entered eflash_loader
[INFO  blflash] Success
```

- [ ] investigate check mismatch
```
./result/bin/blflash check bl602 --port /dev/ttyUSB3
[INFO  blflash::flasher] Start connection...
[TRACE blflash::flasher] 5ms send count 55
[TRACE blflash::flasher] handshake sent elapsed 314.617µs
[INFO  blflash::flasher] Connection Succeed
[INFO  blflash] Bootrom version: 1
[TRACE blflash] Boot info: BootInfo { len: 14, bootrom_version: 1, otp_info: [0, 0, 0, 0, 3, 0, 0, 0, 4c, d1, 15, 42, e8, b4, 1c, 0] }
[INFO  blflash::flasher] Sending eflash_loader...
[INFO  blflash::flasher] Finished 2.584864588s 11.06KB/s
[TRACE blflash::flasher] 5ms send count 500
[TRACE blflash::flasher] handshake sent elapsed 5.322493ms
[INFO  blflash::flasher] Entered eflash_loader
[WARN  blflash::flasher] 0 sha256 not match: f667b62e8058abb10d8f3f3f72b51b4d89174f22a0af14013e389482fb77cc14 != c85e11a0083a27f72f6e1bab9b67cac98d5d31ed90b64b78e6e89e070d782c58
[WARN  blflash::flasher] e000 sha256 not match: 52ae9132371db13af48ebcb117693cbce42f1c61d5c18088e019b70cc37b6b5d != da4d2fe7d42a71246b0e84d64665b70ad701435f89716c48e6f23ef55340eaa0
[WARN  blflash::flasher] f000 sha256 not match: 52ae9132371db13af48ebcb117693cbce42f1c61d5c18088e019b70cc37b6b5d != da4d2fe7d42a71246b0e84d64665b70ad701435f89716c48e6f23ef55340eaa0
[WARN  blflash::flasher] 10000 sha256 not match: 1bf92f63889a71326ba8c4c2fc8816010ba51439e09d65397acd66d3b41931f0 != 64173ba3dc0fad76b9e5b9864d08aeef18bed3652371b7109982b29cdfca6fb1
[WARN  blflash::flasher] 1f8000 sha256 not match: 22e317609ca681d8891dd3d681f3292313ae2fc64611facaf1a1c0c7e8f65ac2 != ae42d69b09c2eb134b202b412c00ff175e10b625e2d3c0a2820378bd341926b8
```

- [x] evaluate flash subcommand
```
./result/bin/blflash flash bl602 --port /dev/ttyUSB3
[INFO  blflash::flasher] Start connection...
[TRACE blflash::flasher] 5ms send count 55
[TRACE blflash::flasher] handshake sent elapsed 325.339µs
[INFO  blflash::flasher] Connection Succeed
[INFO  blflash] Bootrom version: 1
[TRACE blflash] Boot info: BootInfo { len: 14, bootrom_version: 1, otp_info: [0, 0, 0, 0, 3, 0, 0, 0, 4c, d1, 15, 42, e8, b4, 1c, 0] }
[INFO  blflash::flasher] Sending eflash_loader...
[INFO  blflash::flasher] Finished 2.557635888s 11.18KB/s
[TRACE blflash::flasher] 5ms send count 500
[TRACE blflash::flasher] handshake sent elapsed 5.158577ms
[INFO  blflash::flasher] Entered eflash_loader
[INFO  blflash::flasher] Erase flash addr: 0 size: 47504
[INFO  blflash::flasher] Program flash... c85e11a0083a27f72f6e1bab9b67cac98d5d31ed90b64b78e6e89e070d782c58
[INFO  blflash::flasher] Program done 561.937884ms 82.69KB/s
[INFO  blflash::flasher] Erase flash addr: e000 size: 272
[INFO  blflash::flasher] Program flash... da4d2fe7d42a71246b0e84d64665b70ad701435f89716c48e6f23ef55340eaa0
[INFO  blflash::flasher] Program done 5.582771ms 53.12KB/s
[INFO  blflash::flasher] Erase flash addr: f000 size: 272
[INFO  blflash::flasher] Program flash... da4d2fe7d42a71246b0e84d64665b70ad701435f89716c48e6f23ef55340eaa0
[INFO  blflash::flasher] Program done 5.731158ms 53.12KB/s
[INFO  blflash::flasher] Erase flash addr: 10000 size: 1052672
[INFO  blflash::flasher] Program flash... 64173ba3dc0fad76b9e5b9864d08aeef18bed3652371b7109982b29cdfca6fb1
[INFO  blflash::flasher] Program done 12.452855881s 82.56KB/s
[INFO  blflash::flasher] Erase flash addr: 1f8000 size: 5671
[INFO  blflash::flasher] Program flash... ae42d69b09c2eb134b202b412c00ff175e10b625e2d3c0a2820378bd341926b8
[INFO  blflash::flasher] Program done 68.34678ms 81.44KB/s
[INFO  blflash] Success
```
