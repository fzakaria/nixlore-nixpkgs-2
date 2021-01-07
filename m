From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-docker: fix VERSION reporting bug
Date: Thu, 07 Jan 2021 21:00:16 +0000
Message-ID: <108718.c756381189@nixpkgs.nixlore.dev>
In-Reply-To: <108718@nixpkgs.nixlore.dev>
References: <108718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108718#issuecomment-756381189
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:
```
❯ nix build -L '(import (fetchTarball https://github.com/NixOS/nixpkgs/archive/master.tar.gz) {}).nvidia-docker'  && ./result/bin/nvidia-docker version
NVIDIA Docker: @VERSION@
Client:
 Version:           19.03.14
```

After:
```
❯ nix build -L -f. nvidia-docker  && ./result/bin/nvidia-docker version
NVIDIA Docker: 2.5.0
Client:
 Version:           19.03.14
```
