From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubports-click: init at 22-02-2023
Date: Sat, 25 Feb 2023 13:10:46 +0000
Message-ID: <218182.c1445117766@nixpkgs.nixlore.dev>
In-Reply-To: <218182@nixpkgs.nixlore.dev>
References: <218182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218182#issuecomment-1445117766
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 I think I applied all of the changes you suggested, but I still get
```
/home/iko/Developer/nixpkgs〉./result/bin/click framework list                                                                                      02/25/2023 04:09:30 PM

** (process:551735): WARNING **: 16:10:02.140: Failed to load shared library 'libclick-0.4.so.0' referenced by the typelib: libclick-0.4.so.0: cannot open shared object file: No such file or directory
Traceback (most recent call last):
  File "/nix/store/jizdxszfxjxk5zyir27xn2nxl93xlzvn-click-22-02-2023/bin/..click-wrapped-wrapped", line 111, in <module>
    sys.exit(main())
  File "/nix/store/jizdxszfxjxk5zyir27xn2nxl93xlzvn-click-22-02-2023/bin/..click-wrapped-wrapped", line 107, in main
    return mod.run(args)
  File "/nix/store/jizdxszfxjxk5zyir27xn2nxl93xlzvn-click-22-02-2023/bin/../click_package/commands/framework.py", line 71, in run
    return args.func(parser, args)
  File "/nix/store/jizdxszfxjxk5zyir27xn2nxl93xlzvn-click-22-02-2023/bin/../click_package/commands/framework.py", line 26, in list
    for framework in Click.Framework.get_frameworks():
gi.repository.GLib.GError: g-invoke-error-quark: Could not locate click_framework_get_frameworks: libclick-0.4.so.0: cannot open shared object file: No such file or directory (1)
```
The problem is, the result of the build seems to not contain `libclick*.so` at all.
