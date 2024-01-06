From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages_10_1.cudatoolkit: postFixup broken
Date: Sat, 06 Jan 2024 02:20:19 +0000
Message-ID: <244429.c1879501343@nixpkgs.nixlore.dev>
In-Reply-To: <244429@nixpkgs.nixlore.dev>
References: <244429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244429#issuecomment-1879501343
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a reason to prefer this over an optionalString based on the major cuda version?

I suppose it's ok for upstream to move files around between the releases and we don't really have to watch them all that closely.

> The error in the terminal (while blender is still running) is of the same kind as SomeoneSerge described.

Close but not exactly. The original issue was about `cudatoolkit`'s autopatchelf phase failing. Looks like in your case cudatoolkit is "built" without failures (I'll test and reopen the issue if that's not the case), but the blender plug-in fails at runtime.

I think you should file a new issue and link your original comment. It would be helpful if you ran the same thing as `LD_DEBUG=libs blender ...` and posted the results, so we can see which library is trying (and failing) to load `libnvrtc-builtins.so`

EDIT:

Yup, no build-time errors
```
❯ nix-build --arg config '{ allowUnfree = true; }' '<nixpkgs>' -A cudaPackages_10_1.cudatoolkit
/nix/store/ww87ghjrfr4s5x2kfyipn5l9xm3w7jns-cudatoolkit-10.1.243
```
