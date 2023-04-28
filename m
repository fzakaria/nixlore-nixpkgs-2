From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: tracker-miners 3.5.1
Date: Fri, 28 Apr 2023 14:59:40 +0000
Message-ID: <228639.c1527698146@nixpkgs.nixlore.dev>
In-Reply-To: <228639@nixpkgs.nixlore.dev>
References: <228639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228639#issuecomment-1527698146
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is using `nix-build` and putting `gcc test.c && ./a.out` in `buildPhase`:

```
building '/nix/store/rk7zkgkx6mw8rv1v00ik65kpvhcy7d0r-test.drv'...
unpacking sources
unpacking source archive /nix/store/0bsbg9ypb9wj12kfpw51dxz2m3vs14im-ci-cd-demo
source root is ci-cd-demo
patching sources
configuring
no configure script, doing nothing
building
-1 1 Operation not permitted
error: builder for '/nix/store/rk7zkgkx6mw8rv1v00ik65kpvhcy7d0r-test.drv' failed with exit code 1;
```

This is not in builder sandbox and run `gcc test.c && ./a.out` as root:

```
-1 2 No such file or directory
```
