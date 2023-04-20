From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia drivers with linuxPackages_latest
Date: Thu, 20 Apr 2023 18:31:43 +0000
Message-ID: <221035.c1516770772@nixpkgs.nixlore.dev>
In-Reply-To: <221035@nixpkgs.nixlore.dev>
References: <221035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221035#issuecomment-1516770772
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual error is here:

```bash
nvidia-x11> /build/NVIDIA-Linux-x86_64-520.56.06/kernel/nvidia-drm/nvidia-drm-connector.c: In function '__nv_drm_detect_encoder':
nvidia-x11> /build/NVIDIA-Linux-x86_64-520.56.06/kernel/nvidia-drm/nvidia-drm-connector.c:101:18: error: 'struct drm_connector' has no member named 'override_edid'
nvidia-x11>   101 |     if (connector->override_edid) {
nvidia-x11>       |                  ^
```

You should be able to fix this by applying the `nvidia-470xx-fix-linux-6.2.patch` from the `legacy470` package. There aren't any offical updates from nvidia since they've moved on to the `530` release branch.
