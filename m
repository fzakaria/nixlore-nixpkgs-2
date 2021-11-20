From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yambar: build with dual support, both wayland and x11
Date: Sat, 20 Nov 2021 22:28:06 +0000
Message-ID: <146568.c974720407@nixpkgs.nixlore.dev>
In-Reply-To: <146568@nixpkgs.nixlore.dev>
References: <146568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146568#issuecomment-974720407
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, come on. Four scenarios:

- X11 only
- Wayland only
- X11 and Wayland
- None

None can't be. Both is bloat.

X11 is the most used "library".

That being said, I vote for 

```nix
# all-packages.nix
yambar-x11 = callPackage ../applications/misc/yambar { x11Support = true; };
yambar-wayland = callPackage ../applications/misc/yambar { waylandSupport = true; };
yambar = yambar-x11;
```

This way Hydra will cache both for us.

In the case of anyone likes a dual-bloated yambar, ``override` is there for them.
