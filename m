From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NVIDIA] Missing hardware acceleration libraries (Wayland)?
Date: Tue, 04 Apr 2023 18:21:05 +0000
Message-ID: <224332.c1496406749@nixpkgs.nixlore.dev>
In-Reply-To: <224332@nixpkgs.nixlore.dev>
References: <224332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224332#issuecomment-1496406749
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any workaround like using a different driver other than `GBM_BACKEND = "nvidia-drm"`?

it looks like chromium-based browsers are not supported by `nvidia-vaapi-driver`: https://github.com/elFarto/nvidia-vaapi-driver/issues/5 - as far as I can see 

> Shouldn't these be owned by `video` group instead of `root:root`?

They are library files that are stored in `/nix/store` and are world-readable, so the owner/group does not matter. The actual dri devices are in `/dev/dri` and those should already be configured correctly through the default udev rules.
