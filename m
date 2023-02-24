From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ioquake3: fix binaries installation location; bump version
Date: Fri, 24 Feb 2023 19:15:39 +0000
Message-ID: <209008.c1444297243@nixpkgs.nixlore.dev>
In-Reply-To: <209008@nixpkgs.nixlore.dev>
References: <209008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209008#issuecomment-1444297243
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another problem is that now `quake3` does not start when ran from `PATH`:

```
$ export PATH=$(nix-build -A ioquake3)/bin
ioquake3.x86_64
...
"Failed loading ./renderer_opengl2_x86_64.so: ./renderer_opengl2_x86_64.so: cannot open shared object file: No such file or directory"
```

It normally relies on the wrapper to inject correct paths: `--add-flags "+set fs_basepath ${env}`. I think it's now broken.
