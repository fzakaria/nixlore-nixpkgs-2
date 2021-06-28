From: "jkatzmewing" <jkatzmewing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swaylock pam authentication is broken on non-NixOS; pam.d file isn't respected
Date: Mon, 28 Jun 2021 16:57:02 +0000
Message-ID: <128523.c869848474@nixpkgs.nixlore.dev>
In-Reply-To: <128523@nixpkgs.nixlore.dev>
References: <128523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128523#issuecomment-869848474
X-GitHub-Login: jkatzmewing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, ```/etc/pam.d/login``` exists on Ubuntu. There is no ```/etc/pam.d/swaylock``` for the Ubuntu package though. Which is weird, because it's not suid:

```
% ls -l /usr/bin/swaylock
.rwxr-xr-x 74k root 10 Feb  2020 /usr/bin/swaylock
```

TBH this isn't a big deal, because most major distros have working swaylock in their repos anyway.
