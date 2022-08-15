From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-accounting: init at 10.0.12
Date: Mon, 15 Aug 2022 01:23:36 +0000
Message-ID: <179112.c1214510650@nixpkgs.nixlore.dev>
In-Reply-To: <179112@nixpkgs.nixlore.dev>
References: <179112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179112#issuecomment-1214510650
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't agree with dumping everything into `$out`, it's not a proper installation tree, it looks like a dump of what would be inside an AppImage:

```
total 60
lrwxrwxrwx 1 root root    18 Jan  1  1970 AppRun.wrapped -> usr/bin/bananaplus
-r--r--r-- 1 root root   237 Jan  1  1970 README.txt
dr-xr-xr-x 2 root root  4096 Jan  1  1970 apprun-hooks
-r-xr-xr-x 1 root root   325 Jan  1  1970 bananaplus
-r-xr-xr-x 1 root root  1424 Jan  1  1970 bananaplus.desktop
lrwxrwxrwx 1 root root    49 Jan  1  1970 bananaplus.png -> usr/share/icons/hicolor/64x64/apps/bananaplus.png
-r--r--r-- 1 root root  1500 Jan  1  1970 bananaplus.svg
dr-xr-xr-x 2 root root  4096 Jan  1  1970 bin
-r--r--r-- 1 root root 28507 Jan  1  1970 env-vars
-r-xr-xr-x 1 root root  1564 Jan  1  1970 install-banana.sh
dr-xr-xr-x 8 root root  4096 Jan  1  1970 usr
```

No install tree in nixpkgs should create a subtree `$out/usr` with all the program files in there.
