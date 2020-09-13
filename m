From: "reyman" <reyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg path of pinentry listed by nixos is not installed ...
Date: Sun, 13 Sep 2020 08:42:49 +0000
Message-ID: <97861.c691637202@nixpkgs.nixlore.dev>
In-Reply-To: <97861@nixpkgs.nixlore.dev>
References: <97861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97861#issuecomment-691637202
X-GitHub-Login: reyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Yes @NieDzejkob is right, this is the first time i try this thing, using unstable to get some recent patch for yubikey/ssh/luks things.

Perhaps problem of pinentry could be link to https://github.com/NixOS/nixpkgs/issues/95777 ? 

I'm constating another thing strange, after some time i need to restart manually gpg-agent : 
`systemctl --user restart gpg-agent`

```
[root@arkham:~]# ps wwaux|grep gpg-agent
 4124 root      0:00 grep gpg-agent

[root@arkham:~]# systemctl --user restart gpg-agent

[root@arkham:~]# ps wwaux|grep gpg-agent
 4131 root      0:00 /nix/store/76dkq6ahwc32amdbbypmfsdvjkh1ab82-gnupg-2.2.23/bin/gpg-agent --supervised --pinentry-program /nix/store/shw8mdjaiv0gbgzzv5sbnw2g0vjvpkg0-pinentry-1.1.0-curses/bin/pinentry

```

But i see another thing weird, it seems there is another gpg that run sometimes : 

```
[root@arkham:~]# ps wwaux|grep gpg-agent
 4192 root      0:00 gpg-agent --homedir /root/.gnupg --use-standard-socket --daemon
```

So there is some hook somewhere that start another gpg agent, i suppose this is linked to other issues on gpg like https://github.com/NixOS/nixpkgs/issues/92084 / https://github.com/NixOS/nixpkgs/issues/57779  / https://github.com/NixOS/nixpkgs/issues/72597 /
