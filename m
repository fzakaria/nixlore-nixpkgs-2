From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/imaginary: init
Date: Wed, 08 Feb 2023 05:05:51 +0000
Message-ID: <215222.c1422020631@nixpkgs.nixlore.dev>
In-Reply-To: <215222@nixpkgs.nixlore.dev>
References: <215222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215222#issuecomment-1422020631
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't get ports < 1024 to work:
>
> ```
> listen: listen tcp 10.0.0.23:99: bind: permission denied
> ```
>
> Does someone have an idea?

[PrivateUsers=](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#PrivateUsers=) causes the unit to be executed with *no* capabilities in the hosting namespace, so your capability sets do nothing. should work if you drop it.
