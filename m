From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode,vscodium: fix moving files to the trash
Date: Fri, 03 Sep 2021 14:32:08 +0000
Message-ID: <136580.c912584442@nixpkgs.nixlore.dev>
In-Reply-To: <136580@nixpkgs.nixlore.dev>
References: <136580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136580#issuecomment-912584442
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glib`'s closure is small enough, and `vscode` already seems to depend on it via several paths (at least on Linux), so I think that shouldn't be a factor.

```
~ $ nix-store -qR /nix/store/m7c4h7jrr9gfr30rjnhrpdngpmv9g7if-glib-2.68.3-bin
/nix/store/wb33nijl4nzmvrl6rm65kaf2a57q5v4i-libunistring-0.9.10
/nix/store/043h5mh7ax05lnjycay7jc500834nc6l-libidn2-2.3.1
/nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47
/nix/store/7f4kkyb17fi2rphs1q2053885v809zp6-util-linux-2.36.2
/nix/store/9xnwvyzm8x3d7kk3lsvy9wyjdf684x5w-zlib-1.2.11
/nix/store/j74nwv61ghpv6zjzjvc14awggaahgm81-libffi-3.3
/nix/store/qbgczxdjh27k0ylzck15j8148475hvc2-pcre-8.44
/nix/store/rp7v5cirarmjsc0jbl61r6wlf4al9h9i-libselinux-3.0
/nix/store/4fzxscwhxb1q1jrxg0p3g5c9dgxvlp59-glib-2.68.3
/nix/store/m7c4h7jrr9gfr30rjnhrpdngpmv9g7if-glib-2.68.3-bin
```

People using a desktop environment don't have this problem because DE modules add `glib` or `kde-cli-tools` to `systemPackages`, and Electron auto-detects this intelligently, so this is only a fix for people like me who don't use a specific DE.
