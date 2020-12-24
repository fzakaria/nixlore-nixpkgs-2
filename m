From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Thu, 24 Dec 2020 15:59:25 +0000
Message-ID: <104658.c750917176@nixpkgs.nixlore.dev>
In-Reply-To: <104658@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#issuecomment-750917176
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it needs xmodmap ? 
when starting fcitx5:
```
7200  execve("/home/teto/.local/share/../bin/xmodmap", ["xmodmap", "/home/teto/.Xmodmap"], 0x7ffc8fc55388 /* 90 vars */) = -1 ENOENT (No such file or directory)
7200  execve("/home/teto/bin/xmodmap", ["xmodmap", "/home/teto/.Xmodmap"], 0x7ffc8fc55388 /* 90 vars */) = -1 ENOENT (No such file or directory)
7200  execve("/run/wrappers/bin/xmodmap", ["xmodmap", "/home/teto/.Xmodmap"], 0x7ffc8fc55388 /* 90 vars */) = -1 ENOENT (No such file or directory)
7200  execve("/home/teto/.nix-profile/bin/xmodmap", ["xmodmap", "/home/teto/.Xmodmap"], 0x7ffc8fc55388 /* 90 vars */) = -1 ENOENT (No such file or directory)
7200  execve("/etc/profiles/per-user/teto/bin/xmodmap", ["xmodmap", "/home/teto/.Xmodmap"], 0x7ffc8fc55388 /* 90 vars */) = -1 ENOENT (No such file or directory)
7200  execve("/nix/var/nix/profiles/default/bin/xmodmap", ["xmodmap", "/home/teto/.Xmodmap"], 0x7ffc8fc55388 /* 90 vars */) = -1 ENOENT (No such file or directory)
7200  execve("/run/current-system/sw/bin/xmodmap", ["xmodmap", "/home/teto/.Xmodmap"], 0x7ffc8fc55388 /* 90 vars */) = -1 ENOENT (No such file or directory)
7200  execve("/nix/store/pn7higjfyh75k9h74fxkzhccl768h2xs-fcitx5-with-addons-5.0.3/bin/xmodmap", ["xmodmap", "/home/teto/.Xmodmap"], 0x7ffc8fc55388 /* 90 vars */) = -1 ENOENT (No such file or directory)
7200  write(2, "execvp: No such file or director"..., 34) = 34
7200  exit_group(1)                     = ?
```
