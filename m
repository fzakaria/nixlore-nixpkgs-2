From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.so: $LIB dynamic linking tokens expand to lib instead of lib32 on 32bit
Date: Fri, 07 May 2021 16:48:23 +0000
Message-ID: <101597.c834615474@nixpkgs.nixlore.dev>
In-Reply-To: <101597@nixpkgs.nixlore.dev>
References: <101597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101597#issuecomment-834615474
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I don't think it would be a good idea to change this globally, especially if we only do this for `i686-linux` and not other platforms. To emulate what other distros do, I think we would have to build a separate ld specifically for running 32bit applications on a 64bit system, that's different from the ld used on a native 32bit system. Although, I don't think that's a good solution either, since we would have to rebuild everything for both variants. I think we should just keep the current behaviour and workaround this in the projects where this is a problem.

Luckily, for vkBasalt & MangoHud, `vulkan-loader` now allows defining multiple layer files with the same name, but different architectures: https://github.com/KhronosGroup/Vulkan-Loader/pull/525. The vkBasalt package already assumes this works, but `vulkan-loader` (and every other vulkan library) still needs to be updated in nixpkgs. I'm actually testing this out the upgrade right now, and I'll be submitting a PR shortly.
