From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Wed, 08 Feb 2023 10:07:33 +0000
Message-ID: <208866.c1422343852@nixpkgs.nixlore.dev>
In-Reply-To: <208866@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#issuecomment-1422343852
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![running](https://user-images.githubusercontent.com/31200881/217499203-4b66f5ae-5d95-4eb3-b083-0e44fc48f113.png)

The app however fails to launch for the second time:

```shellsession
(re.sonny.Workbench:1111316): Gjs-CRITICAL **: 18:14:49.509: JS ERROR: Gio.IOErrorEnum: Error opening file “/home/chuang/.local/share/re.sonny.Workbench/workbench.vala”: Permission denied
```

And I think it's because the app tries to copy `$out/share/re.sonny.Workbench/workbench-api.vala` to `~/.local/share/re.sonny.Workbench/workbench.vala` on start, but files in Nix store has a 444 mode so it fails at the second run:

```shellsession
[chuang@hawthorn:~]$ ls .local/share/re.sonny.Workbench/workbench.vala -l
-r--r--r-- 1 chuang users 363 Jan  1  1970 .local/share/re.sonny.Workbench/workbench.vala
```
