From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: init at 4.20230120.0
Date: Mon, 14 Nov 2022 14:22:05 +0000
Message-ID: <194841.rc1021602528@nixpkgs.nixlore.dev>
In-Reply-To: <194841.rc1021589059@nixpkgs.nixlore.dev>
References: <194841@nixpkgs.nixlore.dev> <194841.rc1021589059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194841#discussion_r1021602528
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -0,0 +1,303 @@
> [...]
> +  __setattr__ = dict.__setitem__
> +  __delattr__ = dict.__delitem__
> +
> +  def __init__(self, dct):
> +    for key, value in dct.items():
> +      if hasattr(value, 'keys'):
> +        value = DotDict(value)
> +      self[key] = value

You can't take a CC BY-SA work and distribute it in the MIT license, but we do bundle lots of non-MIT code in Nixpkgs, and I don't think there's anything stopping anybody mixing the two, as long as they can follow the terms of both licenses.   All the patches, for example (we have a note about this in the README), and occasionally we'll just include replacement versions of files not as patches (which technically the README note doesn't cover).

So it's complicated.  What we really need in Nixpkgs is per-file license tracking, rather than the misleading idea that "nixpkgs is MIT" or whatever, which isn't really true.  Are we okay with a CC BY-SA program included in Nixpkgs?  I don't see why we wouldn't be, since we already include so many GPL etc files, which have similar conditions.  But we should be clear about it, and probably revise the note in the README to say that in addition to the thing about patches, there are other exceptions which are clearly noted.
