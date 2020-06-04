From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 04 Jun 2020 22:43:55 +0000
Message-ID: <89388.c639155770@nixpkgs.nixlore.dev>
In-Reply-To: <89388@nixpkgs.nixlore.dev>
References: <89388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89388#issuecomment-639155770
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`autogen` won't cross-compile in staging-next. I am currently looking into trying to bisect the issue.

`nix-build -A pkgsCross.aarch64-multiplatform.autogen`

```
checking for GUILE... yes
./configure: line 16698: pkg-config: command not found
awk: fatal: cannot open file `/libguile/version.h' for reading: No such file or directory
configure: error: in `/build/autogen-5.18.12':
configure: error: cannot determine Guile version
See `config.log' for more details
builder for '/nix/store/hm1l7227ps3rzk8bp6i1mygcs3fshwj8-autogen-5.18.12-aarch64-unknown-linux-gnu.drv' failed with exit code 1
error: build of '/nix/store/hm1l7227ps3rzk8bp6i1mygcs3fshwj8-autogen-5.18.12-aarch64-unknown-linux-gnu.drv' on 'ssh://samuel@duffman' failed: builder for '/nix/store/hm1l7227ps3rzk8bp6i1mygcs3fshwj8-autogen-5.18.12-aarch64-unknown-linux-gnu.drv' failed with exit code 1
builder for '/nix/store/hm1l7227ps3rzk8bp6i1mygcs3fshwj8-autogen-5.18.12-aarch64-unknown-linux-gnu.drv' failed with exit code 1
error: build of '/nix/store/hm1l7227ps3rzk8bp6i1mygcs3fshwj8-autogen-5.18.12-aarch64-unknown-linux-gnu.drv' failed
Command exited with non-zero status 1
```

→ https://gist.github.com/6e407c41f925eb6ecb691f26e49bbcd9
