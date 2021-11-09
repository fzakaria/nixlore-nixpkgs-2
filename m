From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi: web interface doesn't work
Date: Tue, 09 Nov 2021 11:12:07 +0000
Message-ID: <145116.c964049666@nixpkgs.nixlore.dev>
In-Reply-To: <145116@nixpkgs.nixlore.dev>
References: <145116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145116#issuecomment-964049666
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does `netstat -plant | grep 10000` say?

```
$ netstat -plant | grep 10000
(Not all processes could be identified, non-owned process info
 will not be shown, you would have to be root to see it all.)
tcp        0      0 0.0.0.0:10000           0.0.0.0:*               LISTEN      17736/kodi.bin
tcp6       0      0 :::10000                :::*                    LISTEN      17736/kodi.bin
```

The port is open and the kodi's web server *is* responding, it's just the chorus webinterface addon that has issues. I've tried with by moving out my `~/.kodi`directory and letting it make one new on startup but the problem is still there.

To temporarily fix it I had to download the upstream [chorus2 distro](https://github.com/xbmc/chorus2/releases/download/19.x-2.4.7/webinterface.default.19.x-2.4.7.zip), unpack it to change the id in the `addon.xml` and change the root directory to have the same, then repack it and install into kodi via the *install addon from zipfile option*, the go to the aforementioned configuration menu and set it as the enabled webinterface.
