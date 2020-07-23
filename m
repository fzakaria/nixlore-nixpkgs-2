From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A single bad generation prevents systemd-boot-builder.py from building later generations
Date: Thu, 23 Jul 2020 07:37:07 +0000
Message-ID: <93694.c662862620@nixpkgs.nixlore.dev>
In-Reply-To: <93694@nixpkgs.nixlore.dev>
References: <93694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93694#issuecomment-662862620
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, this was the exact issue:
```
raceback (most recent call last):
  File "/nix/store/nw6hfg5y5q9lbciq36awbhyigww0p0kx-systemd-boot-builder.py", line 256, in <module>
    main()
  File "/nix/store/nw6hfg5y5q9lbciq36awbhyigww0p0kx-systemd-boot-builder.py", line 225, in main
    write_entry(*gen, machine_id)
  File "/nix/store/nw6hfg5y5q9lbciq36awbhyigww0p0kx-systemd-boot-builder.py", line 95, in write_entry
    subprocess.check_call([append_initrd_secrets, "/boot%s" % (initrd)])
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/subprocess.py", line 359, in check_call
    retcode = call(*popenargs, **kwargs)
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/subprocess.py", line 340, in call
    with Popen(*popenargs, **kwargs) as p:
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/subprocess.py", line 854, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/subprocess.py", line 1702, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
OSError: [Errno 8] Exec format error: '/nix/store/0yjyqy39s4jflyiww0xcfqbp81x6h9lz-append-initrd-secrets/bin/append-initrd-secrets'
```
