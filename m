From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dataexplorer: 3.6.2 -> 3.7.3
Date: Sat, 10 Dec 2022 15:47:34 +0000
Message-ID: <203304.r1212580700@nixpkgs.nixlore.dev>
In-Reply-To: <203304@nixpkgs.nixlore.dev>
References: <203304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203304#pullrequestreview-1212580700
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might need to be marked as x86_64-linux only, since the ofborg checks failed on darwin, and although it builds successfully on aarch64-linux, when I try to run it I get this:

```
Exception in thread "main" java.lang.UnsatisfiedLinkError: Could not load SWT library. Reasons:
        no swt-gtk-4954r7 in java.library.path: /usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
        no swt-gtk in java.library.path: /usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
        no swt in java.library.path: /usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
        Can't load library: /home/djm/.swt/lib/linux/aarch64/libswt-gtk-4954r7.so
        Can't load library: /home/djm/.swt/lib/linux/aarch64/libswt-gtk.so
        Can't load library: /home/djm/.swt/lib/linux/aarch64/libswt.so
        /home/djm/.swt/lib/linux/aarch64/libswt-gtk-4954r7.so: /home/djm/.swt/lib/linux/aarch64/libswt-gtk-4954r7.so: cannot open shared object file: No such file or directory (Possible cause: can't load AMD 64 .so on a AARCH64 platform)
```

Looking at the file in question:
```
$ file ~/.swt/lib/linux/aarch64/libswt-gtk-4954r7.so
/home/djm/.swt/lib/linux/aarch64/libswt-gtk-4954r7.so: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, BuildID[sha1]=820ea11ecd856d89cc3a295bb537a58704b3124b, stripped
```
