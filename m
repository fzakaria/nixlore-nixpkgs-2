From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2020.Q3.1 -> 2020.Q3.2
Date: Thu, 23 Jul 2020 11:47:46 +0000
Message-ID: <93698.c662961707@nixpkgs.nixlore.dev>
In-Reply-To: <93698@nixpkgs.nixlore.dev>
References: <93698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93698#issuecomment-662961707
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it but I’m seeing segfaults when starting vkcube. It does not seem to be directly related to amdvlk itself though.

Having old versions of the (runtime) dependencies in LD_LIBRARY_PATH makes it work.
Switching out vulkan-loader in LD_LIBRARY_PATH with a current version and leaving the rest the same makes vkcube segfault.

Runtime dependencies are: `[ libdrm openssl vulkan-loader wayland xorg.libX11 xorg.libxcb xorg.libxshmfence ]`

That’s all I got so far.
