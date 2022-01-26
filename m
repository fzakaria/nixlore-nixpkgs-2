From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] testers.testGraphical: add
Date: Wed, 26 Jan 2022 17:01:18 +0000
Message-ID: <156613.c1022399564@nixpkgs.nixlore.dev>
In-Reply-To: <156613@nixpkgs.nixlore.dev>
References: <156613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613#issuecomment-1022399564
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if this could be done with an Xvfb.

This currently uses Cage so we have both Wayland and (through Xwayland) X support. I think something similar could be done there, but I'm not sure.

> runInLinuxVM may (or may not) be an option too; has only ~1s startup overhead, but still requires KVM.

Would be really cool if that works, I don't see a huge obstacle but I haven't tried it yet.

>You've probably thought of this already and I won't demand this or anything.

I hadn't actually, didn't even know of its existence! You truly do learn something new every day.

> What's the story for debugging these? (Clearly I haven't debugged graphical VM tests before.)

I added an option `verbose` to `wait_for_text` to help with exactly this. This makes it so that the log contains whatever the OCR reads. You can also do (for example) `nix build -f . audacity.tests.graphical.driverInteractive && ./result/bin/nixos-test-driver` and get an actual view of what the VM is doing in a window.

> We should have a little documentation for this in the manual. 

I agree, but I'm not 100% sure yet if this will be the final interface, so I'm not writing docs _just_ yet.
