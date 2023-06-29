From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 29 Jun 2023 08:15:56 +0000
Message-ID: <225513.c1612609188@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1612609188
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm the only way I've found to make binary artifacts work without patching the julia binary wrapper code is with `buildFHSEnv`. Without the latter `patchelf`can be used for the interpreter, but fails for dynamic libraries because their location seems to be redefined by Julia's wrappers (see https://github.com/JuliaPackaging/JLLWrappers.jl/blob/e793874843742535a44c4bd3de0713f70d441388/src/runtime.jl#L11). The minimum setup (extracted from my PR) is in [fbe-flakes](https://github.com/fedeinthemix/fbe-flakes) and is what I currently use.

![image](https://github.com/NixOS/nixpkgs/assets/7670450/6de2d216-4e4f-462b-b290-7ebede682187)

I've checked several packages, including `Images` which work with some warnings that are likely due to a newer `glibc` in NixOS compared to the machines where the binary artifacts were compiled.
