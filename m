From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID sandbox helper breaks packages in Single User Installation
Date: Wed, 08 Jan 2025 02:29:31 +0000
Message-ID: <121694.c2576581825@nixpkgs.nixlore.dev>
In-Reply-To: <121694@nixpkgs.nixlore.dev>
References: <121694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121694#issuecomment-2576581825
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Creating AppArmor profiles in `/etc/apparmor.d/` worked for me.

I just tried applying this pattern, it did not work.

I'm trying to use `ping`, which is at `/nix/store/0yk6plqc7qwc88ac4sb6ls0yrrs8si23-inetutils-2.5/bin/ping`.

I created `/etc/apparmor.d/nix-inetutils`:
```apparmor
abi <abi/4.0>,

include <tunables/global>

profile nix-inetutils /nix/store/*-inetutils-*/**/* flags=(default_allow) {
  userns,
}
```
I still get the same errors.
```
$ ping 1.1.1.1
ping: Lacking privilege for icmp socket.
```
Running with root also fails:
```
$ sudo $(readlink -f $(which ping)) 1.1.1.1
ping: Lacking privilege for icmp socket.
```
I tried restarting apparmor, tried `sudo apparmor_parser -r /etc/apparmor.d/nix-inetutils`. Also tried inspecting the failed calls with `sudo aa-genprof $(readlink -f $(which ping))`, which adds a lot of configuration to the profile, without success.

Nothing works. This seems to be a hard problem.
