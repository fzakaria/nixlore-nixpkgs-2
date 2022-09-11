From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: 2.0.22 -> 2.24.0
Date: Sun, 11 Sep 2022 15:59:42 +0000
Message-ID: <189911.c1242993599@nixpkgs.nixlore.dev>
In-Reply-To: <189911@nixpkgs.nixlore.dev>
References: <189911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189911#issuecomment-1242993599
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Breaks the build of ffmpeg on aarch64-darwin:
> 
> ```
> ERROR: sdl2 requested but not found
> ```

Shouldn't break according to their changelog, could it be the building of pipewire's ffmpeg? If that's the case, we have an override in `top-level/all-packages.nix`, to `pipewire.ffmpeg.SDL2.pipewireSupport = false` to stop a cycle.
