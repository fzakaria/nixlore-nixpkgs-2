From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conda-shell fails to start "no such file"
Date: Sat, 10 Jul 2021 00:17:38 +0000
Message-ID: <114183.c877519544@nixpkgs.nixlore.dev>
In-Reply-To: <114183@nixpkgs.nixlore.dev>
References: <114183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114183#issuecomment-877519544
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I figured out my issue! Turns out that for some reason there was a directory on my laptop `/host` which chrootenv https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c uses. No clue it was created sometime in 2019.

```shell
$ ls -la /host/path/nginx.conf/
total 8
drwxr-xr-x 2 root root 4096 Dec 21  2019 .
drwxr-xr-x 3 root root 4096 Dec 21  2019 ..
```

Definitely not intentional.
