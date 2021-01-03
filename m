From: "Thunderbottom" <Thunderbottom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Sun, 03 Jan 2021 10:51:08 +0000
Message-ID: <108262.c753598891@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753598891
X-GitHub-Login: Thunderbottom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like `php` isn't installed. Although, yes, I could run it on a nix-shell so I am pretty sure that it is working alright.

**EDIT**: It doesn't work, tried both `php` and `php73`:

```
[nix-shell:~]# php -v
PHP 7.3.24 (cli) (built: Oct 27 2020 11:02:08) ( ZTS )
Copyright (c) 1997-2018 The PHP Group
Zend Engine v3.3.24, Copyright (c) 1998-2018 Zend Technologies
    with Zend OPcache v7.3.24, Copyright (c) 1999-2018, by Zend Technologies
free(): invalid pointer
Aborted (core dumped)
```

**EDIT 2**: Here's the `coredumpctl` and the `gdb` backtrace for `php -v`:

```
           PID: 8888 (.php-wrapped)
           UID: 0 (root)
           GID: 0 (root)
        Signal: 6 (ABRT)
     Timestamp: Sun 2021-01-03 10:57:45 UTC (3s ago)
  Command Line: /nix/store/6g0pahbisdd1jg26y5ixm3ywc04qrx4w-php-with-extensions-7.3.24/bin/php -v
    Executable: /nix/store/ad1gcf2lf2swdhlkh21jqjsg3kdnx8v8-php-7.3.24/bin/php
 Control Group: /user.slice/user-0.slice/session-33.scope
          Unit: session-33.scope
         Slice: user-0.slice
       Session: 33
     Owner UID: 0 (root)
       Boot ID: 972fcb88ce264866add4c9e0436c1884
    Machine ID: 6df95ec0c8304498b2c7c05e45bb6d68
      Hostname: apollo
       Storage: /var/lib/systemd/coredump/core.\x2ephp-wrapped.0.972fcb88ce264866add4c9e0436c1884.8888.1609671465000000.lz4
       Message: Process 8888 (.php-wrapped) of user 0 dumped core.
```

gdb trace:

```gdb
(gdb) bt
#0  0x00007ff55436408a in raise () from /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6
#1  0x00007ff55434e528 in abort () from /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6
#2  0x00007ff5543a58a8 in __libc_message () from /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6
#3  0x00007ff5543aca0a in malloc_printerr () from /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6
#4  0x00007ff5543ae36c in _int_free () from /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6
#5  0x00000000005f229d in zend_hash_destroy ()
#6  0x00007bf54378138f in zm_shutdown_mysqli ()
   from /nix/store/86zavhr7anx1711snwfgjz8sfdy6diiv-php-mysqli-7.3.24/lib/php/extensions/mysqli.so
#7  0x00000000005e7db9 in module_destructor ()
#8  0x00000000005e102c in module_destructor_zval ()
#9  0x00000000005f2d4a in zend_hash_graceful_reverse_destroy ()
#10 0x00000000005e20af in zend_shutdown ()
#11 0x0000000000578662 in php_module_shutdown ()
#12 0x0000000000456f44 in main ()
```
