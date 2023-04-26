From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_1: init at 12.1.1; cudnn: don't break cudaPackages
Date: Wed, 26 Apr 2023 20:00:46 +0000
Message-ID: <227962.c1523973714@nixpkgs.nixlore.dev>
In-Reply-To: <227962@nixpkgs.nixlore.dev>
References: <227962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227962#issuecomment-1523973714
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of nixpkgs-review pr ...

I think `nixpkgs-review` won't pick up `cudaPackages_12_1` without `recurseIntoAttrs`. Maybe we can just

```bash
❯ nix build -L --impure --expr 'with import (builtins.getFlake github:ConnorBaker/nixpkgs/feat/cuda-12_1_1) { config.cudaSupport = true; config.cudaCapabilities = [ "8.6" ]; config.allowUnfree = true; }; cudaPackages'
error: The tag 11.7 of cuda-samples does not exist
```

> FYI it looks like this requires the nvidia_x11_latest geforce driver, I checked the tesla driver releases and there hasn't been one for the 530 branch yet

Hm, idk if there's anything we should do
