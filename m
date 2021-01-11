From: "mintchaos" <mintchaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/amdgpu: add option for Display Core support
Date: Mon, 11 Jan 2021 00:48:03 +0000
Message-ID: <107400.c757575335@nixpkgs.nixlore.dev>
In-Reply-To: <107400@nixpkgs.nixlore.dev>
References: <107400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107400#issuecomment-757575335
X-GitHub-Login: mintchaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't try this full patch, ended up just throwing this in my config for now. But it worked and made my computer usable again. Copied the configs from https://bugzilla.kernel.org/show_bug.cgi?id=210479

```
  boot.kernelPatches = [{
    name = "make amd 6x00 work";
    patch = null;
    extraConfig = ''
      DRM_AMD_DC y
      DRM_AMD_DC_DCN y
      DRM_AMD_DC_DCN3_0 y
          '';
  }];
```

Which is mostly to say that anyone with a modern amdgpu is going to need this. And here's my  vote that this OP's PR gets in.
