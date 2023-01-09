From: "toelke" <toelke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 8.9.1 -> 9.0.0
Date: Mon, 09 Jan 2023 08:08:30 +0000
Message-ID: <206240.c1375240009@nixpkgs.nixlore.dev>
In-Reply-To: <206240@nixpkgs.nixlore.dev>
References: <206240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206240#issuecomment-1375240009
X-GitHub-Login: toelke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a system update, I can also see gitkraken hanging on start. I think your strace was missing the `-f` switch to follow into spawned tasks.

I think this is the relevant error:

```
1671  execve("/nix/store/0lrkvskf790nx5iqqa27z9m88s5vf42z-gitkraken-9.0.0/share/gitkraken/chrome_crashpad_handler", ["/nix/store/0lrkvskf790nx5iqqa27z"..., "--monitor-self-annotation=ptype="..., "--no-rate-limit", "--database=/home/me/.config/GitK"..., "--url=https://f.a.k/e", "--annotation=_productName=GitKra"..., "--annotation=_version=9.0.0", "--annotation=prod=Electron", "--annotation=ver=17.4.11", "--initial-client-fd=61", "--shared-client-connection"], 0x59c003b3f80 /* 73 vars */) = -1 ENOENT (No such file or directory)
```

```
❯ file /nix/store/0lrkvskf790nx5iqqa27z9m88s5vf42z-gitkraken-9.0.0/share/gitkraken/chrome_crashpad_handler
/nix/store/0lrkvskf790nx5iqqa27z9m88s5vf42z-gitkraken-9.0.0/share/gitkraken/chrome_crashpad_handler: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 3.2.0, BuildID[sha1]=3f75dd58204c3bd4bac55d2885561478ad36ea18, not stripped
```

So this command is trying to use a `/lib64/ld-linux-x86-64.so.2` instead of one from /nix.

I have amended my branch to try to fix this. With those fixes I can start gitkraken (again).
