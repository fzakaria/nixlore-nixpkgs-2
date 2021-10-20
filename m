From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2: use atomic bind mounts
Date: Wed, 20 Oct 2021 21:12:48 +0000
Message-ID: <142412.r785001000@nixpkgs.nixlore.dev>
In-Reply-To: <142412@nixpkgs.nixlore.dev>
References: <142412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142412#pullrequestreview-785001000
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to delete store paths:

```
[14:08:46] jon@jon-laptop /home/jon/projects/nixpkgs (master)
$ nix-build -A hello
this path will be fetched (0.04 MiB download, 0.20 MiB unpacked):
  /nix/store/15c875mwri8xx3s0gqsdkdw7sqqyv55c-hello-2.10
copying path '/nix/store/15c875mwri8xx3s0gqsdkdw7sqqyv55c-hello-2.10' from 'https://cache.nixos.org'...
/nix/store/15c875mwri8xx3s0gqsdkdw7sqqyv55c-hello-2.10
[14:08:51] jon@jon-laptop /home/jon/projects/nixpkgs (master)
$ sudo rm -r /nix/store/15c875mwri8xx3s0gqsdkdw7sqqyv55c-hello-2.10
[sudo] password for jon:
[14:09:01] jon@jon-laptop /home/jon/projects/nixpkgs (master)
$ ls /nix/store/15c875mwri8xx3s0gqsdkdw7sqqyv55c-hello-2.10
"/nix/store/15c875mwri8xx3s0gqsdkdw7sqqyv55c-hello-2.10": No such file or directory (os error 2)
```
