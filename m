From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yambar: build with dual support, both wayland and x11
Date: Sun, 21 Nov 2021 01:39:26 +0000
Message-ID: <146568.c974739280@nixpkgs.nixlore.dev>
In-Reply-To: <146568@nixpkgs.nixlore.dev>
References: <146568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146568#issuecomment-974739280
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 ```nix
# all-packages.nix
yambar-x11 = callPackage ../applications/misc/yambar { x11Support = true; };
yambar-wayland = callPackage ../applications/misc/yambar { waylandSupport = true; };
yambar = yambar-x11;
```

> This way Hydra will cache both for us.
> In the case of anyone likes a dual-bloated yambar, ``override` is there for them.

fair enough, I think the derivation itself should at least have a sane default enabled(i.e X11), so the override could be
```nix
yambar-wayland = callPackage ../applications/misc/yambar { x11Support = false; waylandSupport = true; };
```
however I do not see this kind of argument splicing for other *-wayland packages, for instance, applications like pass-wayland, kodi-wayland, bemenu and libraries like glfw, sdl2 all do not impose mutual exclusion when wayland support is enabled. In this caes, they all just buildi with wayland support in addition to x11 support.

Is there a reason why this is the way it is for applications? I understand for libraries, it is for compatibility to avoid passing two versions of the same library into build inputs.
