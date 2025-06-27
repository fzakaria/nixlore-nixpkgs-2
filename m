From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: Using the GPU inside the container with `--nvidia` does not work
Date: Fri, 27 Jun 2025 07:26:21 +0000
Message-ID: <241316.c3011998484@nixpkgs.nixlore.dev>
In-Reply-To: <241316@nixpkgs.nixlore.dev>
References: <241316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241316#issuecomment-3011998484
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the changes to fix https://github.com/NixOS/nixpkgs/issues/419597 (changes: https://github.com/NixOS/nixpkgs/issues/419597#issuecomment-3011995016) distrobox is working as expected:

```
ereslibre in 🌐 hulk in distrobox on  main on ☁️  (auto)
❯ DOCKER_HOST=unix:///var/run/docker.sock DBX_CONTAINER_MANAGER="docker" ./distrobox create --hostname distrobox --name distrobox --additional-flags "--gpus all"
Creating 'distrobox' using image registry.fedoraproject.org/fedora-toolbox:latest        [ OK ]
Distrobox 'distrobox' successfully created.
To enter, run:

distrobox enter distrobox

Successfully copied 2.56kB to /tmp/distrobox.os-release

ereslibre in 🌐 hulk in distrobox on  main on ☁️  (auto)
❯ DOCKER_HOST=unix:///var/run/docker.sock DBX_CONTAINER_MANAGER="docker" ./distrobox enter distrobox
Starting container...                            [ OK ]
Installing basic packages...                     [ OK ]
Setting up devpts mounts...                      [ OK ]
Setting up read-only mounts...                   [ OK ]
Setting up read-write mounts...                  [ OK ]
Setting up host's sockets integration...         [ OK ]
Integrating host's themes, icons, fonts...       [ OK ]
Setting up distrobox profile...                  [ OK ]
Setting up sudo...                               [ OK ]
Setting up user groups...                        [ OK ]
Setting up user's group list...                  [ OK ]
Adding user...                                   [ OK ]
Ensuring user's access...                        [ OK ]

Container Setup Complete!
This is the Z Shell configuration function for new users,
zsh-newuser-install.
You are seeing this message because you have no zsh startup files
(the files .zshenv, .zprofile, .zshrc, .zlogin in the directory
~).  This function can help you with a few settings that should
make your use of the shell easier.

You can:

(q)  Quit and do nothing.  The function will be run again next time.

(0)  Exit, creating the file ~/.zshrc containing just a comment.
     That will prevent this function being run again.

(1)  Continue to the main menu.

--- Type one of the keys in parentheses ---

Aborting.
The function will be run again next time.  To prevent this, execute:
  touch ~/.zshrc
⚠️  First time user password setup ⚠️
New password:
Retype new password:
passwd: password updated successfully
📦[ereslibre@distrobox]~/projects/distrobox% nvidia-smi
Fri Jun 27 07:24:28 2025
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 570.153.02             Driver Version: 570.153.02     CUDA Version: 12.8     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 4090        On  |   00000000:41:00.0 Off |                  Off |
|  0%   50C    P8             12W /  450W |       4MiB /  24564MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+
|   1  NVIDIA GeForce RTX 2080 ...    On  |   00000000:61:00.0 Off |                  N/A |
|  0%   51C    P8             35W /  250W |       4MiB /   8192MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+

+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI              PID   Type   Process name                        GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|  No running processes found                                                             |
+-----------------------------------------------------------------------------------------+
```

I have to finalize the PR that I will open against nixpkgs to fix this.
