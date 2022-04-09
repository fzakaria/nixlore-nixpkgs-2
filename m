From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia support in both docker and podman seems to be broken
Date: Sat, 09 Apr 2022 07:35:05 +0000
Message-ID: <136920.c1093777138@nixpkgs.nixlore.dev>
In-Reply-To: <136920@nixpkgs.nixlore.dev>
References: <136920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136920#issuecomment-1093777138
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not confirm that this is fixed in podman:

```console
$ podman run --runtime nvidia --gpus=all --rm nvidia/cuda:11.6.2-base-ubuntu18.04 nvidia-smi
✔ docker.io/nvidia/cuda:11.6.2-base-ubuntu18.04
Trying to pull docker.io/nvidia/cuda:11.6.2-base-ubuntu18.04...
Getting image source signatures
Copying blob 08a6abff8943 done  
Copying blob 69d7c03b0244 done  
Copying blob 1be50847247c done  
Copying blob cc357b9aa8af done  
Copying blob d184279e0656 done  
Copying config 128013e27f done  
Writing manifest to image destination
Storing signatures
Error: OCI runtime error: time="2022-04-09T09:29:03+02:00" level=error msg="container_linux.go:380: starting container process caused: process_linux.go:545: container init caused: Running hook #0:: error running hook: exit status 1, stdout: , stderr: nvidia-container-cli: initialization error: driver error: failed to process request\n"
```

In fact, basically most calls to `nvidia-container-cli` fail:

```console
$ sudo nvidia-container-cli info
nvidia-container-cli: initialization error: driver error: failed to process request

$ sudo nvidia-container-cli list
nvidia-container-cli: initialization error: driver error: failed to process request
```
