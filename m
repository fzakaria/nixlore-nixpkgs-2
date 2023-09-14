From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: init at 0.4.4
Date: Thu, 14 Sep 2023 13:24:35 +0000
Message-ID: <253578.c1719446925@nixpkgs.nixlore.dev>
In-Reply-To: <253578@nixpkgs.nixlore.dev>
References: <253578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253578#issuecomment-1719446925
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyside6 is finally cached so it's possible to build this now. For some reasons i also get a `normcap.dist` package for free ?

When running normcap though it fails with this error:
```
15:20:57 - CRITICAL - normcap:161 - Uncaught exception! Quitting NormCap!
15:20:57 - CRITICAL - normcap:187 - Uncaught exception! Quitting NormCap! (debug output limited)
Traceback (most recent call last):
  File "/nix/store/8w24h7wh234d4ijwx4yki41ppz17wc6d-normcap-0.4.4/bin/.normcap-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/8w24h7wh234d4ijwx4yki41ppz17wc6d-normcap-0.4.4/lib/python3.10/site-packages/normcap/app.py", line 57, in main
    tray = SystemTray(app, vars(args))
  File "/nix/store/8w24h7wh234d4ijwx4yki41ppz17wc6d-normcap-0.4.4/lib/python3.10/site-packages/normcap/gui/tray.py", line 60, in __init__
    logger.debug("System info:\n%s", system_info.to_dict())
  File "/nix/store/8w24h7wh234d4ijwx4yki41ppz17wc6d-normcap-0.4.4/lib/python3.10/site-packages/normcap/gui/system_info.py", line 165, in to_dict
    "tesseract_path": get_tesseract_path(),
  File "/nix/store/8w24h7wh234d4ijwx4yki41ppz17wc6d-normcap-0.4.4/lib/python3.10/site-packages/normcap/gui/system_info.py", line 81, in get_tesseract_path
    raise RuntimeError(
RuntimeError: No Tesseract binary found! Tesseract has to be installed and added to PATH environment variable.
15:20:57 - CRITICAL - normcap:192 - Please open an issue with the output above on https://github.com/dynobo/normcap/issues
```
Obviously it's missing the `tesseract` dependency, so you will have to add that.
To avoid more problems like that have a look at the AUR package at https://aur.archlinux.org/packages/normcap and its dependencies, this might help.
