From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.@zwave-js/server: init at 1.24.0
Date: Sun, 23 Oct 2022 00:07:03 +0000
Message-ID: <197149.c1287953135@nixpkgs.nixlore.dev>
In-Reply-To: <197149@nixpkgs.nixlore.dev>
References: <197149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197149#issuecomment-1287953135
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a zwave device, but this looks good. Quickly tested the startup and it correctly complains about the missing device I passed.

Next it would be good to add a module and a test, but I think merging this quickly is prudent, so we don't wait for any conflicts.
```
❯ ./result/bin/zwave-server /dev/ttyUSB0
02:05:30.330 DRIVER   ███████╗ ██╗    ██╗  █████╗  ██╗   ██╗ ███████╗             ██╗ ███████╗
                      ╚══███╔╝ ██║    ██║ ██╔══██╗ ██║   ██║ ██╔════╝             ██║ ██╔════╝
                        ███╔╝  ██║ █╗ ██║ ███████║ ██║   ██║ █████╗   █████╗      ██║ ███████╗
                       ███╔╝   ██║███╗██║ ██╔══██║ ╚██╗ ██╔╝ ██╔══╝   ╚════╝ ██   ██║ ╚════██║
                      ███████╗ ╚███╔███╔╝ ██║  ██║  ╚████╔╝  ███████╗        ╚█████╔╝ ███████║
                      ╚══════╝  ╚══╝╚══╝  ╚═╝  ╚═╝   ╚═══╝   ╚══════╝         ╚════╝  ╚══════╝
02:05:30.334 DRIVER   version 10.3.0
02:05:30.334 DRIVER   
02:05:30.334 DRIVER   starting driver...
02:05:30.340 DRIVER   opening serial port /dev/ttyUSB0
02:05:39.355 DRIVER   Failed to open the serial port: Error: No such file or directory, cannot open 
                      /dev/ttyUSB0
02:05:39.358 DRIVER   destroying driver instance...
Unable to start driver ZWaveError: Failed to open the serial port: Error: No such file or directory, cannot open /dev/ttyUSB0 (ZW0100)
    at Driver.openSerialport (/nix/store/wbnp9l09xl99qkz95wjriyhkkwxawjnr-_at_zwave-js_slash_server-1.24.0/lib/node_modules/@zwave-js/server/node_modules/zwave-js/src/lib/driver/Driver.ts:1070:9)
    at Immediate.<anonymous> (/nix/store/wbnp9l09xl99qkz95wjriyhkkwxawjnr-_at_zwave-js_slash_server-1.24.0/lib/node_modules/@zwave-js/server/node_modules/zwave-js/src/lib/driver/Driver.ts:947:5) {
  code: 100,
  context: undefined,
  transactionSource: undefined
}
