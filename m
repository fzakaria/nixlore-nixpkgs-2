From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Mon, 11 Dec 2023 02:09:52 +0000
Message-ID: <255185.rc1421880382@nixpkgs.nixlore.dev>
In-Reply-To: <255185.rc1412724727@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev> <255185.rc1412724727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#discussion_r1421880382
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,202 @@
> [...]
> +    done
> +
> +    # Install libraries
> +    mkdir -p $out/lib
> +    mv libjlinkarm.so* $out/lib
> +    # This library is opened via dlopen at runtime
> +    for libr in $out/lib/*; do
> +      ln -s $libr $out/bin

Okay, It turns out that the J-Link tools do indeed load `libjlinkarm` late at runtime. Adding this dependency using `patchelf --add-needed libjlinkarm.so` did not work, and neitehr did adding `$ORIGIN/../lib` to `appendRunpaths`. strace show that the library is also being loaded from `opt/`:

```
openat(AT_FDCWD, "/nix/store/p587y1wxllcys9xk8xpgydf4g2kal6ba-segger-jlink-794a/bin/../opt/libjlinkarm.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/p587y1wxllcys9xk8xpgydf4g2kal6ba-segger-jlink-794a/opt/libjlinkarm.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/opt/SEGGER/JLink/libjlinkarm.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/opt/SEGGER/JLink/libjlinkarm.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```

I modified the code to link the libraries into `opt/`  instead of `bin/`, which I think is a cleaner solution as it wont pollute the PATH that way.
