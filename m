From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installation-cd: add more guest tools to NixOS graphical installation base
Date: Tue, 17 May 2022 08:41:05 +0000
Message-ID: <172668.c1128589260@nixpkgs.nixlore.dev>
In-Reply-To: <172668@nixpkgs.nixlore.dev>
References: <172668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172668#issuecomment-1128589260
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess most people use VirtualBox, so we should try to make that work. We can disable it when it breaks.

How do you recommend doing this? Setting enabled to true, or having it conditionally set if the package is not marked broken for the kernel in use?

> What's the story after install? Are the extensions installed by default in hardware-configuration.nix? And is this actually tested?

As @adisbladis noted, most of these are userspace daemons that don't change hardware configuration. As for the virtualbox modules, I've never seen it in hardware configurations in the machines I installed with that ISO.

I've tested the ISO extensively on hardware and Qemu VMs. In Qemu it makes the user experience nicer by enabling window resizing and clipboard sharing.
