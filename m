From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty does not include glibc in rpath
Date: Thu, 13 Apr 2023 21:45:08 +0000
Message-ID: <219213.c1507646402@nixpkgs.nixlore.dev>
In-Reply-To: <219213@nixpkgs.nixlore.dev>
References: <219213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219213#issuecomment-1507646402
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the correct way to override default search paths of `vlvnd` is via environment variables like `GBM_BACKENDS_PATH= LIBGL_DRIVERS_PATH= __EGL_VENDOR_LIBRARY_DIRS=`. But `NixOS`/`nixpkgs` intentionally does not embed those into binaries to allow mesa or vendor drivers to be pluged in without the rebuild of the all client apps.
