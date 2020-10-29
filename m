From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer-plugins-base: depends on xext
Date: Thu, 29 Oct 2020 12:52:03 +0000
Message-ID: <102023.c718732137@nixpkgs.nixlore.dev>
In-Reply-To: <102023@nixpkgs.nixlore.dev>
References: <102023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102023#issuecomment-718732137
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why it fails for you.

It works for the normal `aarch64` Hydra build: The [Build 129308524 of job nixos:release-20.09-aarch64:nixpkgs.gst_all_1.gst-plugins-base.aarch64-linux](https://hydra.nixos.org/build/129308524) ([full build output](https://nix-cache.s3.amazonaws.com/log/yn8lbvz2fyxmwjm9qs4rw4956fqhpq6r-gst-plugins-base-1.16.2.drv)) has:

```
Using 'PKG_CONFIG_PATH' from environment with value: '...:/nix/store/dxynnzasg2gvcdb0q8agb69mih1wzyp1-libXext-1.3.4-dev/lib/pkgconfig:...`
...
Run-time dependency xext found: YES 1.3.4
```

Your PR #102032 makes sense to me anyway (`xext` is a dependency of `gst-plugins-base`, so it's good to list it explicitly), but it'd be good to understand why your build is different to the Hydra build.
