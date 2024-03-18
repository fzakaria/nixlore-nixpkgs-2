From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcamera: does not build reproducibly
Date: Mon, 18 Mar 2024 17:03:58 +0000
Message-ID: <230289.c2004467941@nixpkgs.nixlore.dev>
In-Reply-To: <230289@nixpkgs.nixlore.dev>
References: <230289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230289#issuecomment-2004467941
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > However, because we throw away the key after building, this is not possible in the Nix case
> 
> It's possible - this is intentional expected behaviour. Additional modules will be loaded, and the signatures will not exist/be invalid. That tells us the module is not built as a part of libcamera. (and thus we will use it but we don't **trust** it).
> 
> Those will be loaded as an isolated process. The signing process tells us if the module is open source compatible / allowed to be run in the same process space as libcamera - or if it is external and supplied by an untrusted vendor - thus must be run through a separate process and an IPC mechanism.

Thanks for chiming in!

The 'this' I was referring to in 'this is not possible in the Nix case' above was 'having additional signed modules, beyond those shipped with libcamera'. What you're saying that this is indeed not possible, but that's OK and intentional, right? That sounds good!

With that background AFAICS the approach I proposed at https://lists.libcamera.org/pipermail/libcamera-devel/2024-January/040244.html should be OK - do you agree?
