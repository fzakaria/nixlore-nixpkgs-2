From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan disabled in chromium: Couldn't open libvulkan.so.1
Date: Fri, 11 Feb 2022 15:19:19 +0000
Message-ID: <150398.c1036323888@nixpkgs.nixlore.dev>
In-Reply-To: <150398@nixpkgs.nixlore.dev>
References: <150398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150398#issuecomment-1036323888
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporary solution:
`nix-shell -p vulkan-loader --run chromium`
or
`LD_LIBRARY_PATH=$(nix eval --raw nixpkgs.vulkan-loader)/lib:$LD_LIBRARY_PATH chromium`

or, on flakes,
`LD_LIBRARY_PATH=$(nix eval --raw nixpkgs#vulkan-loader)/lib:$LD_LIBRARY_PATH chromium`
