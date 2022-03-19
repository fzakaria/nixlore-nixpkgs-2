From: "drperceptron" <drperceptron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker fails due to storage driver (ZFS with Zen Kernel)
Date: Sat, 19 Mar 2022 05:42:48 +0000
Message-ID: <158459.c1072947281@nixpkgs.nixlore.dev>
In-Reply-To: <158459@nixpkgs.nixlore.dev>
References: <158459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158459#issuecomment-1072947281
X-GitHub-Login: drperceptron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same error message when doing something like `docker load --input $(nix-build)`. Fixed it as per https://github.com/docker/for-linux/issues/46#issuecomment-583949616:
```bash
systemctl stop docker
thin_check --clear-needs-check-flag /var/lib/docker/devicemapper/devicemapper/metadata
thin_check /var/lib/docker/devicemapper/devicemapper/metadata
systemctl start docker
```
I believe it has something to do with low/no disk space.
