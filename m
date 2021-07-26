From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-docker fails when intel-driver is used for xserver because libnvidia-ml.so.1 is not found
Date: Mon, 26 Jul 2021 20:28:46 +0000
Message-ID: <131608.c887004829@nixpkgs.nixlore.dev>
In-Reply-To: <131608@nixpkgs.nixlore.dev>
References: <131608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131608#issuecomment-887004829
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moritzschaefer Thanks for the report.

Couple of things:

1. I don't think the `hello-world` image (which is a `scratch` image with a single binary) has enough structure for `nvidia-docker` to work.
2. Setting `LD_LIBRARY_PATH=... nvidia-docker run ...` doesn't set `LD_LIBRARY_PATH` in the container. You need to run `nvidia-docker run -e LD_LIBRARY_PATH=...` for that.

Can you try running:

```
nvidia-docker run --gpus all nvidia/cuda:11.2.1-base-ubi7 nvidia-smi --list-gpus
```
?
