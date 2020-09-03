From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Thu, 03 Sep 2020 07:53:56 +0000
Message-ID: <91295.c686321462@nixpkgs.nixlore.dev>
In-Reply-To: <91295@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#issuecomment-686321462
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally managed to build a working shellcheck for my system, and confirmed this PR to work again.

Here's some tips for other testers:
- It seems that the binaries are now cached, but the unstable channel is still stuck. However, nixpkgs-unstable is not. If you do `nix build -f channel:nixpkgs-unstable pkgs.shellcheck`, it will be able to realise shellcheck in your store from the cache server, which should allows you to test this!
- In case there are people struggling with long build times or too little of memory on Raspberry Pi 4, I found it quite easy to build on an AWS Graviton instance and `nix-copy-closure` the build results to RPi4. Tried with instance type `a1.xlarge` and image `NixOS-20.03.2351.f8248ab6d9e-aarch64-linux`.
