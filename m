From: "SkyLeite" <SkyLeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Tue, 07 Feb 2023 16:04:35 +0000
Message-ID: <207552.c1421020507@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1421020507
X-GitHub-Login: SkyLeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For simplicity, here's all that's needed to get the 7900 XTX working as of now:

1. Make sure your `inputs.nixpkgs.url` points to `github:NixOS/nixpkgs/nixos-unstable`
2. Set `services.xserver.videoDrivers` to `[ "modesetting" ]` (important. if it's set to `amdgpu` you will get a black screen as soon as X is started. wayland seems to work fine, but I haven't tested it much)

I've been running this on `linuxPackages_testing` (6.2.0-rc6) for around 12 hours with no issues. If the above doesn't work for you, try also changing your kernel to `linuxPackages_testing`.
