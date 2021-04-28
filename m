From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: n8n: fails to start on aarch64
Date: Wed, 28 Apr 2021 03:07:59 +0000
Message-ID: <119687.c828107851@nixpkgs.nixlore.dev>
In-Reply-To: <119687@nixpkgs.nixlore.dev>
References: <119687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119687#issuecomment-828107851
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, only the symlink is owned by root. Here are the corresponding directories:
```
steve@media> ls -la /var/lib/n8n
lrwxrwxrwx 1 root root 11 Apr 17 17:34 /var/lib/n8n -> private/n8n
steve@media> sudo ls -lad /var/lib/private/n8n
drwxr-xr-x 2 64383 64383 4096 Apr 17 17:34 /var/lib/private/n8n
```
So it looks like `/var/lib/private/n8n` is assigned to the `DynamicUser` created by `systemd`.

But in any case, it looks like the error is related to https://github.com/nodejs/node/issues/37061, supposedly fixed in Node 15.9.0
