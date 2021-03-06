From: "ptrcnull" <ptrcnull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium uses Widevine despite having BSD-3 license
Date: Sat, 06 Mar 2021 17:42:19 +0000
Message-ID: <115275.c791997839@nixpkgs.nixlore.dev>
In-Reply-To: <115275@nixpkgs.nixlore.dev>
References: <115275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115275#issuecomment-791997839
X-GitHub-Login: ptrcnull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium downloads the binaries itself and stores them in `$HOME/.config/chromium/WidevineCdm`
```
$ ls -la $HOME/.config/chromium/WidevineCdm
total 16
drwx------  3 patrycja users 4096 Mar  6 18:25 .
drwx------ 29 patrycja users 4096 Mar  6 18:27 ..
drwx------  5 patrycja users 4096 Mar  6 18:25 4.10.1610.0
-rw-------  1 patrycja users   66 Mar  6 18:25 latest-component-updated-widevine-cdm
```
It looks like it's a known issue: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=%23960454
