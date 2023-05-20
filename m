From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: Remove algorithms that do MAC-then-encrypt
Date: Sat, 20 May 2023 05:53:52 +0000
Message-ID: <231165.c1555640779@nixpkgs.nixlore.dev>
In-Reply-To: <231165@nixpkgs.nixlore.dev>
References: <231165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231165#issuecomment-1555640779
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke iOS PhotoSync with NixOS as its SFTP target; when uploading, it is stuck at 0% and reports nothing useful in the app; fortunately at least the server says

```
sshd[17331]: Unable to negotiate with 192.168.10.176 port 49419: no matching MAC found. Their offer: hmac-sha2-256,hmac-sha2-512,hmac-sha1,hmac-sha1-96,hmac-md5,hmac-md5-96,hmac-ripemd160,hmac-ripemd160@openssh.com [preauth]
```
