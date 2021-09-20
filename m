From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: mount /etc in the sandbox
Date: Mon, 20 Sep 2021 08:40:44 +0000
Message-ID: <138562.c922732691@nixpkgs.nixlore.dev>
In-Reply-To: <138562@nixpkgs.nixlore.dev>
References: <138562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138562#issuecomment-922732691
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough. My main concern is that sometimes users put secrets under /etc (and not always well-protected), so read-access to /etc could be enough to defeat the sanbox.

If you want, you could probably find all files that navidrome tries to access with something like this
```
strace navidrome 2>&1 | grep /etc/
```
