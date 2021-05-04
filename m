From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 1.16.0 -> 1.17.1
Date: Tue, 04 May 2021 19:39:45 +0000
Message-ID: <121705.r651575309@nixpkgs.nixlore.dev>
In-Reply-To: <121705@nixpkgs.nixlore.dev>
References: <121705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121705#pullrequestreview-651575309
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer more qualitative reviews, especially if I have done more thorough testing in the top post already and the changeset is bigger than a version/sha256 bump.

Needed to start somewhere...

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/121705#issuecomment-832055766)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-121705-]$ ./results/esphome/bin/esphome /home/fabaff/test.yml run
INFO Reading configuration /home/fabaff/test.yml...
INFO Generating C++ source...
INFO Compiling app...
INFO Running:  platformio run -d /home/fabaff/test-1-17
Processing test-1-17 (board: nodemcu-32s; framework: arduino; platform: platformio/espressif32@3.0.0)
[..]
Hard resetting via RTS pin...
=================================================================================================================== [SUCCESS] Took 48.53 seconds ===================================================================================================================
INFO Successfully uploaded program.
INFO Starting log output from /dev/ttyUSB0 with baud rate 115200
[...^]
[20:39:43][C][web_server:073]: Setting up web server...
[20:39:43][I][app:059]: setup() finished successfully!
[20:39:43][I][app:105]: ESPHome version 1.17.0 compiled on May  4 2021, 20:38:40
[...]
[20:39:43][C][web_server:136]: Web Server:
[20:39:43][C][web_server:137]:   Address: test-1-17.local:80                                                                                                                                                                        
[...]                
```

My log doesn't know colors (could be related to https://github.com/esphome/esphome/pull/1671 which will remove `colorlog` and add a different coloring approach).
