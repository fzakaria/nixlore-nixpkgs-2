From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vulkan-tools-lunarg: init at 1.2.141.0
Date: Tue, 17 Nov 2020 20:08:48 +0000
Message-ID: <103957.c729172555@nixpkgs.nixlore.dev>
In-Reply-To: <103957@nixpkgs.nixlore.dev>
References: <103957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103957#issuecomment-729172555
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I added the library path because vulkaninfo opens libvulkan(found in vulkan-loader) using dlopen. It is documented just above `-DCMAKE_INSTALL_RPATH`. I added `dontPatchELF = true` because vulkan-loader would be removed from RPATH without it.
