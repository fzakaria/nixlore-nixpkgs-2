From: "LinusDierheimer" <LinusDierheimer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Fri, 08 Jul 2022 09:03:48 +0000
Message-ID: <176819.c1178740580@nixpkgs.nixlore.dev>
In-Reply-To: <176819@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#issuecomment-1178740580
X-GitHub-Login: LinusDierheimer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Yureien

`libX11` is not needed if `libXrandr` is installed. `libXrandr` is not needed if `libxcb-randr` is installed. `libxcb-randr` is not needed if running a wayland session and `libwayland-client` is installed. Everything just a fallback.

Same goes for `libMagickCore-{6, 7}`, only one of them is needed if you want to print images in your terminal. Version 6 is mainly supported because that is the version Ubuntu, Debian, etc ship.

`libOSMesa` is supported, because it is mesas software implementation of OpenGL, often exposing a different OpenGL version than the GPU. I support it, because a guy requested it, but i admit that it is a very specific use case.

Terminal detection works, by finding the parent of the current process, until it isn't a known shell or in a list of known non-terminals (sudo for example). I will add `guake-wrapped` to this list. Is there any other process i need to add?
 
---

@06kellyjac 

I think it should be built with all modules enabled (that make sense for Nix). Executable size is barely impacted by it. I agree that it shouldn't automatically install all optional dependencies. That isn't a problem, because fastfetch will run just fine, if it was compiled with the headers for a library not present at runtime.
