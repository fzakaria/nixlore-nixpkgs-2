From: "akiross" <akiross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia support in both docker and podman seems to be broken
Date: Thu, 07 Apr 2022 16:26:55 +0000
Message-ID: <136920.c1091955761@nixpkgs.nixlore.dev>
In-Reply-To: <136920@nixpkgs.nixlore.dev>
References: <136920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136920#issuecomment-1091955761
X-GitHub-Login: akiross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce with docker, using
```
$ sudo docker run --runtime nvidia --gpus=all --rm nvidia/cuda:11.4.1-devel-centos8 nvidia-smi
```
(`--runtime nvidia` has no effect on the output). podman seems to work though:
```
$ podman run --runtime nvidia --gpus=all --rm nvidia/cuda nvidia-smi
Thu Apr  7 16:25:50 2022
+-----------------------------------------------------------------------------+
| NVIDIA-SMI 510.60.02    Driver Version: 510.60.02    CUDA Version: 11.6     |
|-------------------------------+----------------------+----------------------+
<cut>
```
