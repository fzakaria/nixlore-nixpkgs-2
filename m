From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: add a section about enabling OpenCL for Intel GPUs
Date: Tue, 11 Aug 2020 10:45:14 +0000
Message-ID: <95086.c671872841@nixpkgs.nixlore.dev>
In-Reply-To: <95086@nixpkgs.nixlore.dev>
References: <95086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95086#issuecomment-671872841
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following GPU in an 8th generation Intel mobile CPU:
```
00:02.0 VGA compatible controller: Intel Corporation UHD Graphics 620 (rev 07)
```

I added the following config snippet and rebooted:
```
  hardware.opengl.extraPackages = with pkgs; [
    intel-compute-runtime
  ];
```

Now I'm trying to verify the GPU is being recognized.

```
# nix run nixpkgs.clinfo -c clinfo
Number of platforms                               0
```

No dice. I'm on Wayland (Sway), but that shouldn't matter, right?

Edit: Adding `intel-ocl` makes it work. So I'm not sure if the manual entry is correct?
