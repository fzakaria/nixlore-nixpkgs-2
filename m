From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12, gcc13: always mangle __FILE__ into invalid store path
Date: Fri, 15 Sep 2023 06:57:26 +0000
Message-ID: <255192.c1720773101@nixpkgs.nixlore.dev>
In-Reply-To: <255192@nixpkgs.nixlore.dev>
References: <255192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255192#issuecomment-1720773101
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even dedupe is still able to fail `qemu` build, but a bit later:

```
-----------
Command line: `gcc -m64 -mcx16 /build/qemu-8.1.0/build/meson-private/tmpbyikv8nc/testfile.c -o /build/qemu-8.1.0/build/meson-private/tmpbyikv8nc/output.exe -D_FILE_OFFSET_BITS=64 -O0 -Wl,--start-group -laio -Wl,--end-group -Wl,--allow-shlib-undefined` -> 1
stderr:
gcc: fatal error: cannot execute '/nix/store/yabgsv2ahyxk7v8n1msp4z8ybaw12ham-gcc-14.0.0/libexec/gcc/x86_64-unknown-linux-gnu/14.0.0/cc1': execv: Argument list too long
compilation terminated.
-----------
```

Will try a response file instead. Converting to draft.
