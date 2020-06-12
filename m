From: "royneary" <royneary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epkowa recognizes GT-F720 USB scanner only as root
Date: Fri, 12 Jun 2020 14:21:48 +0000
Message-ID: <90184.c643296228@nixpkgs.nixlore.dev>
In-Reply-To: <90184@nixpkgs.nixlore.dev>
References: <90184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90184#issuecomment-643296228
X-GitHub-Login: royneary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out that as root ``LD_LIBRARY_PATH`` is set to ``/nix/store/kyyjfjx4i2vgldbxjn7z6nkr1dxb7c05-sane-config/lib/sane``, wheras for my unprivileged user it's empty.

If I set ``LD_LIBRARY_PATH``, I can scan.

```
$ export LD_LIBRARY_PATH=/nix/store/kyyjfjx4i2vgldbxjn7z6nkr1dxb7c05-sane-config/lib/sane
$ scanimage -L
device `epkowa:interpreter:001:002' is a Epson Perfection V30 flatbed scanner
```

Why is ``LD_LIBRARY_PATH`` not set for my user?
