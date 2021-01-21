From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Thu, 21 Jan 2021 12:42:42 +0000
Message-ID: <100655.c764617430@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-764617430
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe hard-code the typical search path in `/usr` when the provider is not `/`?

If the environment block passed to `SrtGraphics` is empty, then `SrtGraphics` will fall back to what it expects the default search path to be in the absence of environment variables - which *is* the typical search path that you would otherwise have to hard-code. So deleting the environment variable is just as good as setting it to a hard-coded value, and perhaps better. It's certainly simpler!

The fallback isn't *exactly* hard-coded, because we try to apply a little bit of cleverness: for instance if the `ld.so.cache` says your `libGL.so.1` is `/my-distro/is-different/libGL.so.1`, then we'll assume it would be looking for Mesa DRI drivers in `/my-distro/is-different/dri/*_dri.so`, which results in the right thing happening for a FHS hierarchy and for most FHS-adjacent designs (Red Hat `lib`|`lib64`, Arch Linux `lib32`|`lib`, Debian `lib/${multiarch}`, Exherbo `${gnu_tuple}/lib`, possibly others). See the source code for details.

For stacks like EGL and Vulkan where the search path is based on the XDG basedirs spec, we hard-code /usr/share, because that path is part of the definition of the XDG basedirs spec.
