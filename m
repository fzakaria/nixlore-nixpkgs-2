From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box86: init at 0.2.6
Date: Wed, 25 May 2022 09:07:31 +0000
Message-ID: <174113.c1136991073@nixpkgs.nixlore.dev>
In-Reply-To: <174113@nixpkgs.nixlore.dev>
References: <174113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174113#issuecomment-1136991073
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed some small changes. With that it starts to build, but i also don't have a native builder and it takes way too long with emulation. That could also cause issues. Also, it starts with building bootstrap tools like gcc 10.

I really under-estimated this task!

If someone has working armv7l-linux toolchain (stdenv etc), it would be nice if you can build this package, run `box86 -v` and build coreutils for x86 32-bit, copy it to the arm device and run it.

```
[davidak@gaming:~/code/nixpkgs]$ nix build -f . --argstr system "i686-linux" coreutils

[davidak@gaming:~/code/nixpkgs]$ ll result
lrwxrwxrwx 1 davidak users 57 May 25 11:02 result -> /nix/store/bq91nfa9i9pv2l09y0apx7dz8p8cpjgz-coreutils-9.0

nix copy --to ssh://root@10.0.10.238 /nix/store/bq91nfa9i9pv2l09y0apx7dz8p8cpjgz-coreutils-9.0

box86 /nix/store/bq91nfa9i9pv2l09y0apx7dz8p8cpjgz-coreutils-9.0/bin/echo test
```

If that works it is good to merge!
