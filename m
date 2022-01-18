From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable SimpleDRM in the kernel config
Date: Tue, 18 Jan 2022 23:55:59 +0000
Message-ID: <155533.c1015939865@nixpkgs.nixlore.dev>
In-Reply-To: <155533@nixpkgs.nixlore.dev>
References: <155533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155533#issuecomment-1015939865
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't break video during early boot, at best it's rude, at worst it can strand users. Note that starting with 5.15, it is used for EFI and VESA framebuffers too.

The current framebuffer options are *all built-ins*. Moving to modules is a big change. Changing them to built-ins was deemed unacceptable by other contributors in the previous discussion. (¯\\\_(ツ)\_/¯)

Additionally, there are a few deficiencies with the NixOS modules system as it is currently implemented for stage1 (initramfs), that are making this harder than it needs to be.

If built as a module, it will add an additional module that will need to be present in the default set of stage-1 modules, which in turn is problematic because `boot.initrd.availableKernelModules` is a list of modules that *must* be present when building stage-1 or else the build fails. The module could be added conditionally on the kernel version, but this adds a new module that will cause a build failure for custom kernel configurations. I'm not sure this can move forward as modules without `boot.initrd.availableKernelModules` being redone to be less strict.

* * *

I personally think `DRM_SIMPLEDRM` should indeed be enabled as soon as we can, but the changes tested thoroughly first.

I also think it might be better as a built-in. Not because it simplifies some things, but because it means the display will be available ASAP to show the current boot status. Otherwise early boot issues may get needlessly hard to diagnose, where currently they are not.
