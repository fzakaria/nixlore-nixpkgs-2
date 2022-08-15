From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use of custom home option in transmission result failed to set up mount namespacing error
Date: Mon, 15 Aug 2022 12:38:16 +0000
Message-ID: <183429.c1214964304@nixpkgs.nixlore.dev>
In-Reply-To: <183429@nixpkgs.nixlore.dev>
References: <183429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183429#issuecomment-1214964304
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly related, I think whatever kind of hardening this service is using also makes impossible to save specific files outside of /var/lib/transmission. Even if the destination directory is owned `transmission:transmission` or properly set up using ACLs it won't work.

```
Couldn't create "/every": Read-only file system (/build/source/libtransmission/file-posix.c:243)
Couldn't create "/every/component": Read-only file system (/build/source/libtransmission/fdlimit.c:174)
Couldn't create "/every/component/up": Read-only file system (/build/source/libtransmission/fdlimit.c:174)
Couldn't create "/every/component/up/to": Read-only file system (/build/source/libtransmission/fdlimit.c:174)
Couldn't create "/every/component/up/to/destination": Read-only file system (/build/source/libtransmission/fdlimit.c:174)
```
