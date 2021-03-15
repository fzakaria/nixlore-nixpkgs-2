From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09][21.03] PRIME render offload doesn't work on latest builds
Date: Mon, 15 Mar 2021 12:25:30 +0000
Message-ID: <98942.c799378167@nixpkgs.nixlore.dev>
In-Reply-To: <98942@nixpkgs.nixlore.dev>
References: <98942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98942#issuecomment-799378167
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bryanasdev000 I had to enable nvidiaPersistenced to get it working.
> 
> ```
> ❯ nvidia-smi
> Sat Mar 13 10:24:04 2021
> +-----------------------------------------------------------------------------+
> | NVIDIA-SMI 460.56       Driver Version: 460.56       CUDA Version: 11.2     |
> |-------------------------------+----------------------+----------------------+
> | GPU  Name        Persistence-M| Bus-Id        Disp.A | Volatile Uncorr. ECC |
> | Fan  Temp  Perf  Pwr:Usage/Cap|         Memory-Usage | GPU-Util  Compute M. |
> |                               |                      |               MIG M. |
> |===============================+======================+======================|
> |   0  GeForce 930MX       On   | 00000000:01:00.0 Off |                  N/A |
> | N/A   59C    P8    N/A /  N/A |      3MiB /  2004MiB |      0%      Default |
> |                               |                      |                  N/A |
> +-------------------------------+----------------------+----------------------+
> 
> +-----------------------------------------------------------------------------+
> | Processes:                                                                  |
> |  GPU   GI   CI        PID   Type   Process name                  GPU Memory |
> |        ID   ID                                                   Usage      |
> |=============================================================================|
> |    0   N/A  N/A      2097      G   ...xorg-server-1.20.10/bin/X        2MiB |
> +-----------------------------------------------------------------------------+
> ```
> 
> I am also using gdm currently.

Awesome! I didn't have a lot of time to work on it these days but I will test it as soon as possible on my laptop.

Interestingly, having to force the GPU to stay on means that at some point the GDM is failing to discover/activate the GPU...
