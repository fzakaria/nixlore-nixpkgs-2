From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Raspberry Pi 4B SD-Card Install Image
Date: Sun, 26 Jul 2020 10:40:11 +0000
Message-ID: <93824.c663971760@nixpkgs.nixlore.dev>
In-Reply-To: <93824@nixpkgs.nixlore.dev>
References: <93824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93824#issuecomment-663971760
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't get it to work with the root_owner option. I think it's result is the following:
```bash
[moritz@nixos:~/nixpkgs]$ ls -l /run/media/moritz/
total 8
drwxr-xr-x 3 moritz users 4096 Jan  1  1970 NIXOS_BOOT
drwxr-xr-x 4 root   root  4096 Jan  1  1970 NIXOS_SD

[moritz@nixos:~/nixpkgs]$ ls -l /run/media/moritz/NIXOS_SD/
total 236
drwx------ 2 root   root   16384 Jan  1  1970 lost+found
drwxr-xr-x 3 moritz users   4096 Jan  1  1970 nix
-r--r--r-- 1 moritz users 217404 Jan  1  1970 nix-path-registration
```
So the root directory is owned by the specified user but not the files in it. Maybe I did something wrong so you should still try it out.


Edit: Updating qemu to 5.1.0-rc1 and using fakeroot did work but I don't know if that change would currently be accepted (as it is not yet a stable release; see https://wiki.qemu.org/Planning/5.1 for their current plans)
