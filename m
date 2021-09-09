From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia-{docker,podman}: update
Date: Thu, 09 Sep 2021 11:27:53 +0000
Message-ID: <136958.c916001559@nixpkgs.nixlore.dev>
In-Reply-To: <136958@nixpkgs.nixlore.dev>
References: <136958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136958#issuecomment-916001559
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to execute a simple `nvidia-smi` command before and after this patch with both docker and podman using an upstream nvidia image:

```sh
❯ podman run --runtime nvidia --rm nvidia/cuda:11.2.1-base-ubi7 nvidia-smi --list-gpus
GPU 0: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-16efc9cd-6886-5c12-52f8-2bef887747d9)
```

```sh
❯ docker run --runtime nvidia --rm nvidia/cuda:11.2.1-base-ubi7 nvidia-smi --list-gpus
GPU 0: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-16efc9cd-6886-5c12-52f8-2bef887747d9)
```

I am also able to list devices from an upstream tensorflow image with both docker and podman:

```sh
❯ podman run -e TF_CPP_MIN_LOG_LEVEL=1 -e LD_LIBRARY_PATH=/usr/lib/x86_64-linux-gnu --runtime nvidia --rm tensorflow/tensorflow:2.4.2-gpu python -c 'import tensorflow as tf; print(tf.config.list_physical_devices("GPU"))'
[PhysicalDevice(name='/physical_device:GPU:0', device_type='GPU')]
```

```sh
❯ docker run -e TF_CPP_MIN_LOG_LEVEL=1 -e LD_LIBRARY_PATH=/usr/lib/x86_64-linux-gnu --runtime nvidia --rm tensorflow/tensorflow:2.4.2-gpu python -c 'import tensorflow as tf; print(tf.config.list_physical_devices("GPU"))'
[PhysicalDevice(name='/physical_device:GPU:0', device_type='GPU')]
```
