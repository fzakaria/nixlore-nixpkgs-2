From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Runtime conflict for libpng in ROOT 6.22.08
Date: Wed, 19 May 2021 01:57:24 +0000
Message-ID: <123408.c843685800@nixpkgs.nixlore.dev>
In-Reply-To: <123408@nixpkgs.nixlore.dev>
References: <123408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123408#issuecomment-843685800
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a side, I first tried `nix-bisect` with the following:
```
git bisect run bisect-env root -e "TBrowser a" -q
```
But `git` complains:
```
 0x00007f263868eded in __libc_start_main + 0xed from /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libc.
 0x000000000040115a in _start + 0x2a from /nix/store/wjwm97rs48ynzi9kcv2hwys6wx8p003h-root-6.22.08/bin/root.exe
Root > bisect run failed:
exit code 129 from 'bisect-env root -e TBrowser a -q' is < 0 or >= 128
```
Do you have any suggestion to make this automated bisect work?
