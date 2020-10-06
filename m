From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnuradio: rewrite
Date: Tue, 06 Oct 2020 08:44:39 +0000
Message-ID: <99685.c704124171@nixpkgs.nixlore.dev>
In-Reply-To: <99685@nixpkgs.nixlore.dev>
References: <99685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99685#issuecomment-704124171
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, first of all, thanks for all your work on this, gnuradio is a real beast with all its reverse dependencies and wrappers.

I tried to test your branch, checking out your branch and doing `nix-build -A gnuradio` and the build runs through. However I cannot get gnuradio companion to work:
``` bash
$ git log --oneline -n 1
8b984f5c78d (HEAD -> pkg/gnuradio, doronbehar/pkg/gnuradio) treewide/(gnuradio plugins): Add log4cpp as it's needed now. 

$ nix-build -A gnuradio
[...]

$ ls -l result
lrwxrwxrwx 1 akrimm users 68  6. Okt 10:13 result -> /nix/store/pysmpxcsbrb49shlqdm0qlhgknwzyh4c-gnuradio-wrapped-3.8.2.0

$ result/bin/gnuradio-companion 
Traceback (most recent call last):
  File "/nix/store/pysmpxcsbrb49shlqdm0qlhgknwzyh4c-gnuradio-wrapped-3.8.2.0/bin/.gnuradio-companion-wrapped", line 59, in check_gtk
    gi.require_version('Gtk', '3.0')
  File "/nix/store/4c1scdiqkyjlplqmd0f2w62yxm5l0fp5-python3-3.8.5-env/lib/python3.8/site-packages/gi/__init__.py", line 129, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available

During handling of the above exception, another exception occurred:
``` bash
Traceback (most recent call last):
  File "/nix/store/pysmpxcsbrb49shlqdm0qlhgknwzyh4c-gnuradio-wrapped-3.8.2.0/bin/.gnuradio-companion-wrapped", line 100, in <module>
    check_gtk()
  File "/nix/store/pysmpxcsbrb49shlqdm0qlhgknwzyh4c-gnuradio-wrapped-3.8.2.0/bin/.gnuradio-companion-wrapped", line 67, in check_gtk
    die(err, "Failed to initialize GTK. If you are running over ssh, "
  File "/nix/store/pysmpxcsbrb49shlqdm0qlhgknwzyh4c-gnuradio-wrapped-3.8.2.0/bin/.gnuradio-companion-wrapped", line 41, in die
    gi.require_version('Gtk', '3.0')
  File "/nix/store/4c1scdiqkyjlplqmd0f2w62yxm5l0fp5-python3-3.8.5-env/lib/python3.8/site-packages/gi/__init__.py", line 129, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```

From your comment in the meta issue i gathered that the wrapper is working for you. Any idea what I'm doing different?
