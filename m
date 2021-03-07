From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Sun, 07 Mar 2021 11:16:48 +0000
Message-ID: <102341.c792260097@nixpkgs.nixlore.dev>
In-Reply-To: <102341@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#issuecomment-792260097
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zen kernel with these patches worked just now. Currently compiling vanilla 5.11...

> theoretically reduce attack surface on kernel of users who don't use anbox.

I think protecting themself against theoretical attack vectors should be left to the user. Someone who cares about things like that would have build their own kernels anyways.

> I think it is also possible to set kernel options in the anbox module itself by setting boot.kernelPatches

It would but that'd mean local kernel builds after activating anbox which isn't a great UX.  
We'd also have to add a channel blocking hydra job for this and I'm not sure how comfortable I'd feel blocking on something as unstable as e.g. an anbox test (which couldn't run in hydra anyways in its current form because of adb).
