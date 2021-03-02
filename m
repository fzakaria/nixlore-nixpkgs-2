From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Tue, 02 Mar 2021 18:07:52 +0000
Message-ID: <114024.c789103855@nixpkgs.nixlore.dev>
In-Reply-To: <114024@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#issuecomment-789103855
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a very strange issue, I'm not entirely sure how to tackle it. Doing some research, I didn't find anything pointing to the problem being game-specific, the only remark is that it's a D3D9 game, so maybe disabling newer APIs might change things? Plus, you said you tested other games as well, this probably won't help.

We could enable DXVK debug mode with `DXVK_LOG_LEVEL=debug`, and if that points nowhere, check with validation layers by adding `vulkan-validation-layers` to the Steam expression's `extraLibraries` and setting `VK_INSTANCE_LAYERS=VK_LAYER_KHRONOS_validation`. To do so,

1. Disable the `programs.steam` module;
2. Enable opengl/dri and the things the module does;
3. Override `steam` with the nvidia drivers and the validation layers;
4. Add the overridden steam to `environment.systemPackages`;
5. Add the above variable definition to the game command;
