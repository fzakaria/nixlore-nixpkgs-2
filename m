From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: 1.13.1 -> 1.14.1
Date: Sun, 27 Aug 2023 17:25:52 +0000
Message-ID: <251818.rc1306697638@nixpkgs.nixlore.dev>
In-Reply-To: <251818.patch.5bb1396badb1@nixpkgs.nixlore.dev>
References: <251818@nixpkgs.nixlore.dev> <251818.patch.5bb1396badb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251818#discussion_r1306697638
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/0000-fix-drm-path.patch b/pkgs/os-specific/linux/evdi/0000-fix-drm-path.patch
> @@ -1,31 +0,0 @@
> [...]
> - # Note: this can be removed once it is in kernel tree and Kconfig is properly used
> - CONFIG_DRM_EVDI := m
> --ccflags-y := -isystem include/uapi/drm include/drm $(CFLAGS) $(EL8FLAG) $(EL9FLAG) $(RPIFLAG)
> -+ccflags-y := -isystem include/uapi/drm $(CFLAGS) $(EL8FLAG) $(EL9FLAG) $(RPIFLAG)
> - evdi-y := evdi_platform_drv.o evdi_platform_dev.o evdi_sysfs.o evdi_modeset.o evdi_connector.o evdi_encoder.o evdi_drm_drv.o evdi_fb.o evdi_gem.o evdi_painter.o evdi_params.o evdi_cursor.o evdi_debug.o evdi_i2c.o
> - evdi-$(CONFIG_COMPAT) += evdi_ioc32.o
> - obj-$(CONFIG_DRM_EVDI) := evdi.o
> -diff --git a/module/evdi_drm.h b/module/evdi_drm.h

https://github.com/DisplayLink/evdi/commit/28d518f58b9d7a9a984fc03f95e3a450b8eedfa6
https://github.com/DisplayLink/evdi/commit/9a1317968a61b637939a002730c1c2a0530b34d6
