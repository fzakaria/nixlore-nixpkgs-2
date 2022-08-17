From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paros: init at 3.2.13
Date: Wed, 17 Aug 2022 15:05:05 +0000
Message-ID: <185031.c1218135245@nixpkgs.nixlore.dev>
In-Reply-To: <185031@nixpkgs.nixlore.dev>
References: <185031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185031#issuecomment-1218135245
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it does lauch in macOS, there are .exe, .bat, .dll and .so files in `$out/share/paros`, but not .dylib files.

``` bash
[nix-shell:~/.cache/nixpkgs-review/pr-185031]$  ls -l results/paros/share/paros/
total 7084
-r--r--r--  1 smancill admin   53248 Dec 31  1969 IeEmbed.exe
-r--r--r--  1 smancill admin  188416 Dec 31  1969 MozEmbed.exe
-r--r--r--  1 smancill admin     130 Dec 31  1969 autoupd.bat
dr-xr-xr-x 10 smancill admin     320 Dec 31  1969 db
dr-xr-xr-x  3 smancill admin      96 Dec 31  1969 filter
-r--r--r--  1 smancill admin  122880 Dec 31  1969 jdic.dll
-r--r--r--  1 smancill admin   21045 Dec 31  1969 libjdic.so
-r--r--r--  1 smancill admin  469345 Dec 31  1969 libmozembed-linux-gtk1.2.so
-r--r--r--  1 smancill admin  455336 Dec 31  1969 libmozembed-linux-gtk2.so
-r--r--r--  1 smancill admin   19779 Dec 31  1969 libtray.so
dr-xr-xr-x  8 smancill admin     256 Dec 31  1969 license
dr-xr-xr-x  3 smancill admin      96 Dec 31  1969 log
-r--r--r--  1 smancill admin    9431 Dec 31  1969 mozembed-linux-gtk1.2
-r--r--r--  1 smancill admin    9467 Dec 31  1969 mozembed-linux-gtk2
-r--r--r--  1 smancill admin 5791584 Dec 31  1969 paros.jar
-r--r--r--  1 smancill admin   13206 Dec 31  1969 paros_logo.ico
dr-xr-xr-x  3 smancill admin      96 Dec 31  1969 plugin
-r--r--r--  1 smancill admin   11331 Dec 31  1969 release.txt
dr-xr-xr-x  3 smancill admin      96 Dec 31  1969 session
-r--r--r--  1 smancill admin      20 Dec 31  1969 startserver.bat
-r--r--r--  1 smancill admin     171 Dec 31  1969 startserver.sh
-r--r--r--  1 smancill admin   57344 Dec 31  1969 tray.dll
dr-xr-xr-x 16 smancill admin     512 Dec 31  1969 xml
```

I would rather see a cleanup of the install tree removing those Windows files, and maybe marking this package as Linux only if those shared libraries are needed to run.
