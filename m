From: "tomcur" <tomcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Sat, 26 Sep 2020 11:29:51 +0000
Message-ID: <91674.c699483134@nixpkgs.nixlore.dev>
In-Reply-To: <91674@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#issuecomment-699483134
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this PR with `guiModule = "zest"`, when loading ZynAddSubFx as a plugin in a different application and trying to open the GUI, it will complain that `libzest.so` cannot be found and shows a blank screen. I've tried patching the `Zyn*.so` object files in `lib/vst` using patchelf, but they're actually all statically linked, so I'm not quite sure where the issue is.

When I add the directory of `libzest.so` to `LD_LIBRARY_PATH` the plugin's GUI works, so it seems these statically linked objects are still doing some dynamic loading.
