From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium headless / chromedriver (Selenium) does not work inside nix sandbox
Date: Tue, 31 Aug 2021 11:59:52 +0000
Message-ID: <136207.c909169595@nixpkgs.nixlore.dev>
In-Reply-To: <136207@nixpkgs.nixlore.dev>
References: <136207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136207#issuecomment-909169595
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You do get an error about fontconfig, but chromium doesn't make it at all clear that it's fatal.
The error is:
```
Fontconfig error: Cannot load default config file: No such file: (null)
```

Full output:
```
building '/nix/store/20rf4z3mgzx686pqbd92h8iizln5iy3j-chromium-headless-invocation.drv'...
Fontconfig error: Cannot load default config file: No such file: (null)
[0831/115840.025440:ERROR:bus.cc(393)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
[0100/000000.034084:WARNING:vaapi_wrapper.cc(588)] VAAPI video acceleration not available for swiftshader
/build/.attr-0: line 1:     3 Trace/breakpoint trap   /nix/store/bmxdc9h4p6sj57s34s27rhl0p9xq85l2-chromium-92.0.4515.159/bin/chromium-browser --headless --no-sandbox --disable-gpu --screenshot "https://github.com"
[0100/000000.034911:ERROR:gpu_init.cc(441)] Passthrough is not supported, GL is swiftshader
[0100/000000.035713:ERROR:zygote_linux.cc(608)] Zygote could not fork: process_type renderer numfds 4 child_pid -1
[0100/000000.035808:ERROR:zygote_linux.cc(640)] write: Broken pipe (32)
builder for '/nix/store/20rf4z3mgzx686pqbd92h8iizln5iy3j-chromium-headless-invocation.drv' failed with exit code 133
error: build of '/nix/store/20rf4z3mgzx686pqbd92h8iizln5iy3j-chromium-headless-invocation.drv' failed
```
