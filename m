From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wire-desktop blocks UI with login screen
Date: Thu, 22 Dec 2022 15:43:25 +0000
Message-ID: <205707.c1362988914@nixpkgs.nixlore.dev>
In-Reply-To: <205707@nixpkgs.nixlore.dev>
References: <205707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205707#issuecomment-1362988914
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aidalgol why do you think it's related? The issue complains about silent fallback to software rendering, but no crash.

In the `GPUFeatureStatus`, I see most of the rendering to be disabled / software rendering too:

```
ℹ️  @wireapp/desktop/main [2022-12-22 15:23:52] GPUFeatureStatus: {
  '2d_canvas': 'disabled_software',
  canvas_oop_rasterization: 'disabled_off',
  direct_rendering_display_compositor: 'disabled_off_ok',
  gpu_compositing: 'disabled_software',
  multiple_raster_threads: 'enabled_on',
  opengl: 'disabled_off',
  rasterization: 'disabled_software',
  raw_draw: 'disabled_off_ok',
  video_decode: 'disabled_software',
  video_encode: 'disabled_software',
  vulkan: 'disabled_off',
  webgl: 'disabled_off',
  webgl2: 'disabled_off',
  webgpu: 'disabled_off'
}
⚠️  @wireapp/desktop/main [2022-12-22 15:23:52] 2D canvas unavailable, disabling hardware acceleration
```

…but even slow software rendering doesn't seem to work.
