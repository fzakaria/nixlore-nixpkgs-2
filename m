From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autogen fail to build outside /nix/store
Date: Wed, 09 Jun 2021 01:07:29 +0000
Message-ID: <106165.c857294718@nixpkgs.nixlore.dev>
In-Reply-To: <106165@nixpkgs.nixlore.dev>
References: <106165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106165#issuecomment-857294718
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this error on an unprivileged (i.e. no daemon) Nix installation by disabling the sandbox.
```bash
nix-build '<nixpkgs>' -A autogen --option sandbox false
```
```
checking for references to /tmp/nix-build-autogen-5.18.16.drv-0/ in /nix/store/0b0g70bdlkv86nsz49wa73ikyjf00c7m-autogen-5.18.16-bin...
RPATH of binary /nix/store/0b0g70bdlkv86nsz49wa73ikyjf00c7m-autogen-5.18.16-bin/bin/autogen contains a forbidden reference to /tmp/nix-build-autogen-5.18.16.drv-0/
builder for '/nix/store/59l8kb8mxrzjqff4x0r5z4sxscj7psj4-autogen-5.18.16.drv' failed with exit code 1
error: build of '/nix/store/59l8kb8mxrzjqff4x0r5z4sxscj7psj4-autogen-5.18.16.drv' failed
```
It seems to me that this is because the sandboxed build uses `/build` as the build directory, which is hardcoded in the package's rpath removal sed command. However, unsandboxed builds happen in `/tmp/nix-build-*` which is not matched by the sed command.
