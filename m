From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME shell 44 crashes if GNOME boxes from Nix shell installs Debian 11 x86_64 (netinst)
Date: Thu, 20 Apr 2023 11:53:08 +0000
Message-ID: <226355.c1516196407@nixpkgs.nixlore.dev>
In-Reply-To: <226355@nixpkgs.nixlore.dev>
References: <226355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226355#issuecomment-1516196407
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just trying to install a Windows from an ISO also immediately triggers the issue. The relevant part of the log says:

```
Apr 20 13:38:59 canaan .gnome-boxes-wr[11317]: Calling org.gnome.SessionManager.Inhibit failed: GDBus.Error:org.gnome.SessionManager.GeneralError: Invalid inhibit flags
Apr 20 13:38:59 canaan kernel: .gnome-session-[6949]: segfault at 7f2fe2813584 ip 00007f282b55216d sp 00007ffe9be66258 error 4 in libgobject-2.0.so.0.7600.1[7f282b527000+33000] likely on CPU 1 (core 0, socket 0)
```

The backtraces look the same.

@jtojnar I've added a log with valgrind enabled:
[crash.log](https://github.com/NixOS/nixpkgs/files/11286016/crash.log)
