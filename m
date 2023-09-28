From: "angryzor" <angryzor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Thu, 28 Sep 2023 11:43:44 +0000
Message-ID: <243671.c1738985512@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1738985512
X-GitHub-Login: angryzor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @angryzor Thanks for opening this issue and for the root-cause analysis you have done.
> 
> Do you still plan on trying to make a patch for this or would it be good if someone else picked this up?

I've been a bit preoccupied with other things lately, I'm sorry for the radio silence. The issue is that this is a lot more complex than I initially thought. I thought it was just some variables to be set during compilation or a small patch to be added to the derivation, but this specific guest additions package currently packages a binary distribution built by Oracle itself, so the strings are compiled into the binary.

I could try using buildFHSEnv to create an FHS wrapper environment, but it's kind of dirty since the source code for the guest additions seems to be available: the main virtualbox package is built from source and the source package it uses includes (as far as I can see, unless I'm missing something) the source code for the guest additions, so I'm not sure why the guest additions package instead uses the prebuilt binaries.

The better solution is probably to instead rework the package to build from source... However, I'm a bit out of my depth with building an entire package from scratch, and also kind of afraid that I would break things with such a large change.

I'll have another look at it this weekend, if I can't figure it out I'll pass on the torch.

> > The new version of the guest additions starts the resizing service as `VBoxClient --vmsvga-session`, a new service that relies on a kernel module called `vmwgfx`. This kernel module shows errors on my machine. I'm currently not sure if they are relevant:
> > ```
> > May 28 08:42:48 devbox kernel: [drm:vmw_msg_ioctl [vmwgfx]] *ERROR* Failed to open channel.
> > May 28 08:42:48 devbox kernel: [drm:vmw_msg_ioctl [vmwgfx]] *ERROR* Failed to open channel.
> > ```
> 
> `vmwgfx` is VMWare's guest driver. I would be surprised if Virtual Box was using it.

It does, their VMSVGA driver is an implementation of VMWare's protocol.
