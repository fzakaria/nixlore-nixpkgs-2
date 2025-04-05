From: "BeatScherrer" <BeatScherrer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: Using the GPU inside the container with `--nvidia` does not work
Date: Sat, 05 Apr 2025 20:43:21 +0000
Message-ID: <241316.c2781087470@nixpkgs.nixlore.dev>
In-Reply-To: <241316@nixpkgs.nixlore.dev>
References: <241316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241316#issuecomment-2781087470
X-GitHub-Login: BeatScherrer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone stumbling on this issue:

I use the following workaround with `nvidia-container-toolkit`:
```
hardware.nvidia-container-toolkit.enable = true
```
```
 distrobox create -i <image> --name <name> --additional-flags "--device=nvidia.com/gpu=all"
```
and nvidia drivers seem to work fine.
