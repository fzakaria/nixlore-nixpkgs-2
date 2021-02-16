From: "fanzeyi" <fanzeyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Tue, 16 Feb 2021 06:30:33 +0000
Message-ID: <105038.c779617495@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-779617495
X-GitHub-Login: fanzeyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh well, this is a fun digging.

So apparently dyld in nixpkgs was last updated in macOS 10.12 release to 433.5. The function used in fixing Python's ctypes issue appeared in dyld-832.7.1.tar.gz. ~~So this issue probably is gonna hinge on #101229~~ (That one is only updating to 10.13, which is still three versions away from having `_dyld_shared_cache_contains_path`.) Now I can ~~certainly~~ write an overlay locally to update dyld and build Python with it but I don't know if there is a good way to have the Python in nixpkg supports it.

Update: now I realized simply updating dyld will not work since it depends on xnu (because of the `Availability.h` header), and updating xnu seems to be tricky (heavily patched in Nix and I don't want to rebuild the world). I resorted to patching `mach-o/dyld.h` with only the addition of the new function (It's just an `extern` so why not?), and one more patch to Python bypassing a runtime check for reasons I don't exactly understand (possibly related to `MACOSX_DEPLOYMENT_TARGET` setting).

My messy overlay file and patches (note this is very reckless so probably only use if you know what it means): https://gist.github.com/fanzeyi/3af0396eb5cfaa81ad30af427b1e8069
