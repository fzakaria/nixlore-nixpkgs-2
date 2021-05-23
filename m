From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: init at 4107
Date: Sun, 23 May 2021 12:52:13 +0000
Message-ID: <124057.rc637542176@nixpkgs.nixlore.dev>
In-Reply-To: <124057.rc637452652@nixpkgs.nixlore.dev>
References: <124057@nixpkgs.nixlore.dev> <124057.rc637452652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124057#discussion_r637542176
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -0,0 +1,148 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +    dontWrapGApps = true; # non-standard location, need to wrap the executables manually
> +
> +    postFixup = ''
> +      sed -i 's#/usr/bin/pkexec#pkexec\x00\x00\x00\x00\x00\x00\x00\x00\x00#g' "$out/${primaryBinary}"

I used gdb to see how the syscall is made, based on [this](https://stackoverflow.com/questions/37743596/gdb-catch-syscall-condition-and-string-comparisson), which shows how to break on syscall string argument values (the file path given to `stat()`):

```
$ sudo gdb -p $(pgrep sublime_text)
(gdb) catch syscall stat
(gdb) condition 1 $_streq((char *)$rdi, "/usr/bin/pkexec")
(gdb) continue

# pressing save now in my non-root user's Sublime on /etc/nixos/configuration.nix, which is a root-owned file

Thread 14 ".sublime_text-w" hit Catchpoint 1 (call to syscall stat), 0x00007f6d44152555 in __xstat64 ()
   from /nix/store/vaf92wc23m067q9aig6zjkcnjvrg768n-glibc-2.32-46/lib/libc.so.6

(gdb) backtrace
#0  0x00007f6d44152555 in __xstat64 ()
   from /nix/store/vaf92wc23m067q9aig6zjkcnjvrg768n-glibc-2.32-46/lib/libc.so.6
#1  0x00007f6d44702df1 in __xstat64 ()
   from /nix/store/f48az5jm3c6jlnzgcg526xci8y66k51m-libredirect-0/lib/libredirect.so
#2  0x000000000063f37a in ?? ()
#3  0x0000000000702c13 in ?? ()
#4  0x000000000081ee7d in ?? ()
#5  0x000000000086e0c4 in ?? ()
#6  0x00000000004fd49f in ?? ()
#7  0x00007f6d4422fe9e in start_thread ()
   from /nix/store/vaf92wc23m067q9aig6zjkcnjvrg768n-glibc-2.32-46/lib/libpthread.so.0
#8  0x00007f6d4416149f in clone ()
   from /nix/store/vaf92wc23m067q9aig6zjkcnjvrg768n-glibc-2.32-46/lib/libc.so.6
```

This confirmed that indeed `__xstat64` is the one to debug.
