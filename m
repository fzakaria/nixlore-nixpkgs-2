From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Wed, 01 Nov 2023 12:35:09 +0000
Message-ID: <248972.c1788881650@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1788881650
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, overlays was a concept I hadn't learned yet. But it should have made sense that this is what I should look into.

I will try that. Thanks

[Edit]
That kind-of worked. But it didn't ensure all correct dependencies
```
› coolercontrol 
Traceback (most recent call last):
  File "/nix/store/if65mq6vmnpgsixav6hhgn3vp9pnh1zi-coolercontrol-0.17.1/bin/.coolercontrol-wrapped", line 6, in <module>
    from coolercontrol.coolercontrol import main
  File "/nix/store/if65mq6vmnpgsixav6hhgn3vp9pnh1zi-coolercontrol-0.17.1/lib/python3.10/site-packages/coolercontrol/coolercontrol.py", line 30, in <module>
    from PySide6 import QtCore
ImportError: /nix/store/ld03l52xq2ssn4x0g5asypsxqls40497-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/zrq9b75k3sv0l45n66rz72c4h03i1dbw-glib-2.76.4/lib/libglib-2.0.so.0)
```
Perhaps I need to just wait for the merge...
