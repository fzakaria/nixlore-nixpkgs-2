From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-dev (88.0.4300.0): ozone/wayland does not work
Date: Tue, 02 Feb 2021 12:01:24 +0000
Message-ID: <103049.c771587316@nixpkgs.nixlore.dev>
In-Reply-To: <103049@nixpkgs.nixlore.dev>
References: <103049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103049#issuecomment-771587316
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maxhille @colemickens could you also report your Wayland compositor and GPU? Maybe that's related. I did test this on Sway and Weston (IIRC) with an old AMD Radeon HD 6950 GPU (Mesa's Radeon R600 Gallium3D Driver).

I've also started following a few upstream issues that could be related:
- [Issue 1125485: [ozone wayland] Crash when Hardware Acceleration is enabled](https://bugs.chromium.org/p/chromium/issues/detail?id=1125485) (seems Nvidia specific though)
- [Issue 1158244: [wayland] chromium fails to start](https://bugs.chromium.org/p/chromium/issues/detail?id=1158244) (reproducible on wlroots-based compositors)

I'm still not sure if this is an upstream issue, GPU driver or Wayland compositor related issue, or Nixpkgs specific (either due to our Chromium packaging, due to some specific system dependencies, or due to issues with our Nix store paths).
@maxhille if you want you could also try to investigate this with e.g. `strace` (IIRC I briefly had a look but it's not a priority for me since I don't use Google Chrome).
