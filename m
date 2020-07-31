From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Mesa drivers break with patchelf 0.11
Date: Fri, 31 Jul 2020 06:50:30 +0000
Message-ID: <91145.c666961069@nixpkgs.nixlore.dev>
In-Reply-To: <91145@nixpkgs.nixlore.dev>
References: <91145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91145#issuecomment-666961069
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On latest unstable (a45f68ccac476dc37ddf294530538f2f2cce5a92) sway fails with the following:
```
MESA-LOADER: failed to open radeonsi (search paths /run/opengl-driver/lib/dri)
failed to load driver: radeonsi
MESA-LOADER: failed to open kms_swrast (search paths /run/opengl-driver/lib/dri)
failed to load driver: kms_swrast
MESA-LOADER: failed to open swrast (search paths /run/opengl-driver/lib/dri)
failed to load swrast driver
2020-07-31 09:38:43 - [backend/drm/renderer.c:19] Failed to create GBM device
2020-07-31 09:38:43 - [backend/drm/backend.c:203] Failed to initialize renderer
2020-07-31 09:38:43 - [backend/backend.c:163] Failed to open DRM device 9
2020-07-31 09:38:43 - [backend/backend.c:304] Failed to open any DRM device
2020-07-31 09:38:43 - [sway/server.c:47] Unable to create backend
```

I'm using `amdgpu` driver on my AMD gpu. This is also reproducible on latest master. 

Can't check on d020ee0, but it does work on bdac777. Is this the same issue or should I open another one?
