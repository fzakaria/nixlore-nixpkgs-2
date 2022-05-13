From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installation-cd: add more guest tools to NixOS graphical installation base
Date: Fri, 13 May 2022 11:52:52 +0000
Message-ID: <172668.c1125976870@nixpkgs.nixlore.dev>
In-Reply-To: <172668@nixpkgs.nixlore.dev>
References: <172668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172668#issuecomment-1125976870
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that there are 2 ffmpeg packages in graphical iso image. Can this be fixed somehow?

thats because of
```
  pipewire = callPackage ../development/libraries/pipewire {
    # ffmpeg depends on SDL2 which depends on pipewire by default.
    # Break the cycle by disabling pipewire support in our ffmpeg.
    ffmpeg = ffmpeg.override {
      SDL2 = SDL2.override {
        pipewireSupport = false;
      };
    };
  };
```
