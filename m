From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM authentication for nginx not working on NixOS
Date: Fri, 26 Mar 2021 17:24:34 +0000
Message-ID: <117578.c808393390@nixpkgs.nixlore.dev>
In-Reply-To: <117578@nixpkgs.nixlore.dev>
References: <117578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117578#issuecomment-808393390
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With sandbox mode error running `unix_chkpwd`
```
systemd-coredump[72542]: [🡕] Process 72540 (unix_chkpwd) of user 60 dumped core.
```

Need to find a running `unix_chkpwd` with `strace` - `strace -ff -o /var/log/unix_chkpwd_log /run/wrappers/bin/unix_chkpwd`
