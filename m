From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dangling symlinks are not currently detected
Date: Thu, 18 Mar 2021 04:25:21 +0000
Message-ID: <107782.c801612606@nixpkgs.nixlore.dev>
In-Reply-To: <107782@nixpkgs.nixlore.dev>
References: <107782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107782#issuecomment-801612606
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar result in a different place:
```
$ ls /nix/store/68nknmy289lhldmf4yrrbb3r77d5ba9d-systemd-247.3/lib/environment.d/99-environment.conf -l
lrwxrwxrwx 1 root root 30 Dec 31  1969 /nix/store/68nknmy289lhldmf4yrrbb3r77d5ba9d-systemd-247.3/lib/environment.d/99-environment.conf -> ../../../../../etc/environment
```
I have no idea what that package is about, I stumbled across this in a different context, but that symlink is pointing... out of the filesystem, it seems like.
