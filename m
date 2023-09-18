From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: 20230809 -> unstable-2023-09-16
Date: Mon, 18 Sep 2023 12:25:12 +0000
Message-ID: <255869.c1723303416@nixpkgs.nixlore.dev>
In-Reply-To: <255869@nixpkgs.nixlore.dev>
References: <255869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255869#issuecomment-1723303416
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, so you're saying that it works on your machine? :upside_down_face: 

I had issues with my 6700XT not starting into desktop any more ...

```
(EE) AMDGPU(0): [drm] Failed to open DRM device for pci:0000:08:00.0: No such file or directory
vesa: Refusing to run, Framebuffer or dri device present
(WW) VGA arbiter: cannot open kernel arbiter, no multi-card support
(EE) Screen 0 deleted because of no matching config section.
(II) UnloadModule: "amdgpu"
(EE) Device(s) detected, but none match those in the config file.
(EE)
Fatal server error:
(EE) no screens found(EE)
(EE) Server terminated with error (1). Closing log file.
Unable to run X server
```

... not sure why, but maybe these commits, that came right after the **unreleased version** you committed, have something to do with it?

- https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/?id=fd44bdae459a2df0b1dc434af06590c4a3cc914f
- https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/?id=ae80f1f10609ee6b81f96b98b97aecdb52b5ff5f

But to be honest, I don't really care about diagnosing issues with binary blobs from a pre-release. All I can tell you that with this version, my desktop started working again.

So since we already got into the game of shipping unreleased versions, I'd suggest that until we get to the next **released version** of linux-firmware, we bump with extreme prejudice, at even the slightest hint of an issue, instead of only now demanding a full paper trail of accountability.
