From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-vkcapture: enable 32bit support
Date: Sun, 28 Aug 2022 20:51:56 +0000
Message-ID: <188699.rc956780313@nixpkgs.nixlore.dev>
In-Reply-To: <188699.rc956778582@nixpkgs.nixlore.dev>
References: <188699@nixpkgs.nixlore.dev> <188699.rc956778582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188699#discussion_r956780313
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
> @@ -22,8 +23,27 @@ stdenv.mkDerivation rec {
> [...]
> +    wayland
> +  ]
> +  ++ lib.optionals (!stdenv.isi686) [
> +    obs-studio
> +  ];
> +
> +  # Support 32bit Vulkan applications by linking in the 32bit Vulkan layer
> +  postInstall = lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") ''

> We can't get this file without building the package for 32bit including all dependencies?

We could, it's just text. That wouldn't help us though and I'm pretty sure nix would fail build.

> Would cp'ing this file reduce the dependency tree?

No. The file references the 32bit build's .so that is to be loaded by VK.

> If we compare to `"x86_64-linux"` we should restrict platforms to `"x86_64-linux" "i686-linux`

I don't see a reason why aarch64-linux or riscv-linux shouldn't have access to obs-vkcapture to capture native VK games.

On x86_64, we have the special case that we want the i686-linux layer aswell. When the time comes where we need/want the armv7l-linux layer in addition to the aarch64-linux one, it'd be simple enough to change.

This is the same pattern employed by Mangohud and similar VK layers FYI.
