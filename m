From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-docker error: "ldconfig failed with error code: 1: unknown"
Date: Fri, 27 Sep 2024 23:08:43 +0000
Message-ID: <173953.c2380259513@nixpkgs.nixlore.dev>
In-Reply-To: <173953@nixpkgs.nixlore.dev>
References: <173953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173953#issuecomment-2380259513
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only applies if you're trying to access your gpu in the "old" way. With CDI, you should run your image with:

```
docker run --rm --device=nvidia.com/gpu=all -it image-name:latest bash
```

if you're using nixos, you can enable support for this with   `hardware.nvidia-container-toolkit.enable = true;`. You will no longer need   `virtualisation.docker.enableNvidia = true;`
