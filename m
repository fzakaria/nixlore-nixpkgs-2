From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Thu, 04 Mar 2021 23:55:22 +0000
Message-ID: <114000.c791038122@nixpkgs.nixlore.dev>
In-Reply-To: <114000@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#issuecomment-791038122
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I was able to test with nvidia proprietary with:

```nix
{
    initrd.availableKernelModules = [ "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" ];

    kernelParams = [
      "nvidia-drm.modeset=1"
      "quiet"
      "splash"
    ];
}
```

I had some console text, then plymouth was visible, a black screen and then gdm.

Do you want me to open a new issue for that? and maybe wait for the PR to be in unstable.
