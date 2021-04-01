From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libva errors due to missing dependency on google-chrome
Date: Thu, 01 Apr 2021 13:09:15 +0000
Message-ID: <118240.c811896255@nixpkgs.nixlore.dev>
In-Reply-To: <118240@nixpkgs.nixlore.dev>
References: <118240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118240#issuecomment-811896255
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this only print an error or does Chrome fail to launch?
From `dlopen of /usr/lib/dri/radeonsi_drv_video.so failed` I assume that this not on NixOS. GPU drivers are unfortunately handled in a pretty impure way (it's complicated) so this often causes issues, especially outside of NixOS.

The output of `ldd /usr/lib/dri/radeonsi_drv_video.so` might be helpful. Not sure if we can do something about this as it seems like `radeonsi_drv_video.so` (outside of the control of Nixpkgs) requires `libLLVM-11.so` (and depending on the OS/distro version it could depend on a different LLVM version). If you want/need VA-API support you might be able to use `$LD_LIBRARY_PATH`.
