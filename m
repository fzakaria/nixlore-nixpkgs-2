From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/containers: move to settings model for containersConf
Date: Sat, 03 Apr 2021 14:49:56 +0000
Message-ID: <118409.c812875557@nixpkgs.nixlore.dev>
In-Reply-To: <118409@nixpkgs.nixlore.dev>
References: <118409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118409#issuecomment-812875557
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing on my local machine which has an RTX 2080 Super:

```
❯ nvidia-smi --list-gpus
GPU 0: GeForce RTX 2080 SUPER (UUID: GPU-16efc9cd-6886-5c12-52f8-2bef887747d9)
```

Without this PR:

```
❯ podman run --runtime nvidia --rm nvidia/cuda:11.2.1-base-ubi7 nvidia-smi --list-gpus
ERRO[0000] error reading system config "/etc/containers/containers.conf": unable to decode configuration /etc/containers/containers.conf: Near line 7 (last key parsed ''): Key 'engine' has already been defined.
```

With this PR:
```
❯ podman run --runtime nvidia --rm nvidia/cuda:11.2.1-base-ubi7 nvidia-smi --list-gpus
GPU 0: GeForce RTX 2080 SUPER (UUID: GPU-16efc9cd-6886-5c12-52f8-2bef887747d9)
```
