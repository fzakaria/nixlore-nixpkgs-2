From: "jmettes" <jmettes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd: Unable to load host key, empty file
Date: Fri, 05 Feb 2021 04:48:16 +0000
Message-ID: <98842.c773785297@nixpkgs.nixlore.dev>
In-Reply-To: <98842@nixpkgs.nixlore.dev>
References: <98842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98842#issuecomment-773785297
X-GitHub-Login: jmettes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My band-aid to the symptoms has been making the host keys read-only and immutable

```
ssh-keygen -t rsa -b 4096 -f /etc/ssh/ssh_host_rsa_key -N ""
ssh-keygen -t ed25519 -f /etc/ssh/ssh_host_ed25519_key -N ""
chmod -w /etc/ssh/ssh_host_*
chattr +i /etc/ssh/ssh_host_*
```

I haven't been able to reproduce the issue since. No idea what the root cause of the issue is though.
