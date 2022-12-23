From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable lxd socket and not service
Date: Fri, 23 Dec 2022 12:57:42 +0000
Message-ID: <207048.c1363931864@nixpkgs.nixlore.dev>
In-Reply-To: <207048@nixpkgs.nixlore.dev>
References: <207048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207048#issuecomment-1363931864
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor well the same, i'd like for lxd to not start at boot, but start only once i want to use it for example by typing "lxc list".

i figured out how to do it by doing services.lxd.wantedBy = lib.mkForce []; but that does seems like an ugly solution.
also the service is still enabled it just never starts by itself.

on other distros you can do stuff like systemctl disable lxd.service and systmectl enable lxd.socket.
that way the service will start only when you try to use it (for example by running an lxc command).
