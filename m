From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: fix sandbox-paths option
Date: Tue, 25 May 2021 14:06:03 +0000
Message-ID: <123970.c847900036@nixpkgs.nixlore.dev>
In-Reply-To: <123970@nixpkgs.nixlore.dev>
References: <123970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123970#issuecomment-847900036
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone should stumble on this with errors like
```
./configure: /bin/sh: bad interpreter: No such file or directory
```
here is the workaround I used to get going again
```
BUSYBOX_PATH=`nix-build --no-out-link '<nixpkgs>' -A busybox`/bin/busybox
sudo nixos-rebuild switch  --flake .  --option extra-sandbox-paths /bin/sh=$BUSYBOX_PATH
```
