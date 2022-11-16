From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run postfix test interactively with single-user Nix
Date: Wed, 16 Nov 2022 20:01:57 +0000
Message-ID: <201524.c1317598048@nixpkgs.nixlore.dev>
In-Reply-To: <201524@nixpkgs.nixlore.dev>
References: <201524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201524#issuecomment-1317598048
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem only occurs on single-user installations. I cannot reproduce on NixOS. As mentioned in the older issue this is a permission problem.

On NixOS with **multi-user Nix** both the Nix store and `/var/lib/postfix` are owned by `root`:
```pycon
>>> print(*machine.execute("ls -la --dereference /var/lib/postfix/conf"))
0 total 54
drwxr-xr-x 2 root root  4096 Nov 16 19:52 .
drwxr-xr-x 5 root root  4096 Nov 16 19:52 ..
-r--r--r-- 2 root root    17 Jan  1  1970 aliases
-rw-r--r-- 1 root root 12288 Nov 16 19:52 aliases.db
-r--r--r-- 1 root root  1529 Jan  1  1970 main.cf
-r--r--r-- 1 root root  2695 Jan  1  1970 master.cf
-r--r--r-- 2 root root 20463 Jan  1  1970 postfix-files
```

On non-NixOS with **single-user Nix** the Nix store is owned by the user but `/var/lib/postfix` is owned by `root`.
```pycon
>>> print(*machine.execute("ls -la --dereference /var/lib/postfix/conf"))
0 total 46
drwxr-xr-x 2 root   root    4096 Nov 16 20:03 .
drwxr-xr-x 4 root   root    4096 Nov 16 20:03 ..
-r--r--r-- 2 396403 100000    17 Jan  1  1970 aliases
-r--r--r-- 2 396403 100000  1529 Jan  1  1970 main.cf
-r--r--r-- 2 396403 100000  2695 Jan  1  1970 master.cf
-r--r--r-- 2 396403 100000 21194 Jan  1  1970 postfix-files
```
