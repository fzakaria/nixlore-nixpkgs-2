From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 17 Jan 2021 23:52:48 +0000
Message-ID: <100655.c761902995@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-761902995
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it should be soname-match:libGLESv2_*.so.* instead of soname:libGLESv2_*.so.*. The way it is, it will search for a library with literal asterisks, and fail.

Yes, thanks, that's certainly a bug. If you have any games that this matters for, I'd be interested to know which ones - I suspect everything on Steam uses "desktop GL" or Vulkan, rather than GLES.

> Because the stock cache I was using from the soldier runtime didn't have these, it skipped them

You can't use a `ld.so.cache` from one environment (like the soldier runtime) and expect it to list libraries from a different environment (like yours). The reason we're reading the `ld.so.cache` is exactly that (at least on more typical FHS-style systems) it tells us which libraries are available, without us having to hard-code our own idea of which directories are going to be searched.

If you don't have a `ld.so.cache` in your environment, the only correct way to create it is to run `ldconfig` with appropriate arguments so that it finds *your* libraries, from whatever stack you're interested in (whether that's the "real" NixOS system, or a specially-prepared bwrap environment for Steam, or even a specially-prepared environment solely made to provide graphics drivers).

> tell pressure-vessel/capsule-capture-libs to also look at `$PRESSURE_VESSEL_GRAPHICS_PROVIDER/etc/ld.so.cache`.

If capsule-capture-libs is told to look in a sysroot (like `$PRESSURE_VESSEL_GRAPHICS_PROVIDER`) then it should already be looking for `/etc/ld.so.cache` relative to that sysroot. More precisely, it is meant to behave as though the sysroot was the root filesystem - so even an absolute symbolic link to, for example, `/foo/bar` should get interpreted as `${sysroot}/foo/bar` (contrary to how the kernel would normally interpret it). If you find places where this is not the case, then those are bugs.

> Unless I'm very mistaken, wrapping the Steam Client does not affect pressure-vessel in this regard. I didn't make any modifications to the Steam expression, and it's still bwraped, but that didn't seem to help. pressure-vessel apparently still needs to find the dynamic linker of its own accord

Perhaps I'm confused, but if you're running Steam and its child processes like `steamwebhelper` in a filesystem namespace via a bwrap container, and pressure-vessel-wrap is another child process of Steam, then surely pressure-vessel-wrap starts in the same filesystem namespace as Steam; therefore if Steam can see `/lib64/ld-linux-x86-64.so.2` (possibly a symlink) in its view of the filesystem, then pressure-vessel-wrap is running in the same view of the filesystem, and so will be run by that same ELF interpreter, without needing to be wrapped specially?

(pressure-vessel does also need to be able to find the dynamic linker at that path *in the graphics provider*, if different.)

If you are running pressure-vessel "by hand" for testing, that's fine, but you will need to be running it in the same environment in which you plan to run Steam when the whole joined-up system is in place.

> VK_ICD_FILENAMES specifically needs to be set to paths that don't reference the sysroot

Yes, they should all be behaving like that: the idea is that if a sysroot is passed to `SrtGraphics`, then *every* filename is looked up as though the sysroot was really the root filesystem.

It's a bit strange that these environment variables are taken into account when looking into a sysroot, and perhaps they should be ignored, or perhaps pressure-vessel-wrap should be building a new environment block that is fed to `SrtGraphics` to find the graphics drivers: we don't really have a coherent story for what environment variables should mean in this case. I did mention that this was more for development/debugging than for production use...
