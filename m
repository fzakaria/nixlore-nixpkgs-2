From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using both virtualisation.docker.rootless.enable and virtualisation.docker.enableNvidia fails
Date: Fri, 31 Mar 2023 04:40:45 +0000
Message-ID: <223538.c1491278630@nixpkgs.nixlore.dev>
In-Reply-To: <223538@nixpkgs.nixlore.dev>
References: <223538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223538#issuecomment-1491278630
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reproduced your problem. But it is certain that the current problem is not one of the problems solved by my PR. 

also tested with `no-cgroup = true` option.
```
docker run --runtime nvidia --rm nvidia/cuda:11.7.0-base-ubi7 nvidia-smi
docker: Error response from daemon: Unknown runtime specified nvidia.
See 'docker run --help'.
 sudo docker run --runtime nvidia --rm nvidia/cuda:11.7.0-base-ubi7 nvidia-smi
Failed to initialize NVML: Unknown Erro
```
