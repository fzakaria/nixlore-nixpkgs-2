From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Thu, 25 Aug 2022 17:49:30 +0000
Message-ID: <161278.c1227584762@nixpkgs.nixlore.dev>
In-Reply-To: <161278@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#issuecomment-1227584762
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with docker (or podman):

```
git clone https://gist.github.com/gdamjan/9f3e4a4016459d3e12f576ec0813c785.git
git clone -b make-portable https://github.com/gdamjan/nixpkgs.git

# run an interactive docker (or podman)
docker run -ti --rm \
  -v $PWD/9f3e4a4016459d3e12f576ec0813c785:/work \
  -v $PWD/nixpkgs:/nixpkgs \
  -e NIX_PATH=nixpkgs=/nixpkgs \
  nixos/nix:latest

# inside the container:
nix-build /work/default.nix
ls result/
sha256sum result/demo_1.0.raw
```

you should get `4fe5cb3ceabf8eae59b5cccda64ea380fc3ce1406bd1584551fff418246c5fff  result/demo_1.0.raw`

the built image then can be run on any Linux with systemd>=240:
```
sudo portablectl attach --now --runtime $PWD/demo_1.0.raw
```
(ideally images are put in `/var/lib/portables/`)
