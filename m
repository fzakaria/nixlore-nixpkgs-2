From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Fri, 22 Jan 2021 23:52:00 +0000
Message-ID: <100655.c765770722@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-765770722
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i believe the flatpak version of proton 5.13 does not use pressure-vessel at all

Correct. Valve's official Proton builds 5.13+ are built for soldier and run in the soldier container. Flathub's unofficial/community Proton builds are built for the freedesktop.org Flatpak runtime instead, and do not use soldier or pressure-vessel, because pressure-vessel can't work inside Flatpak (I'm working on Flatpak features that will make it possible but they're not ready yet).

However, the Flatpak version *is* in a container, and a lot of pressure-vessel's container setup code is copied directly from Flatpak, so some of the things that are unusual about pressure-vessel are equally unusual in Flatpak. Notably, input device detection can't rely on udev device properties or the udev monitor because the protocol for those can't reliably cross the container boundary, so SDL and Proton/Wine have to do it the hard way, by monitoring /dev and /sys with inotify and classifying devices from first principles.

> Amdgpu-pro is, as I understand it, a binary distribution from amd

I suspect amdgpu-pro *doesn't* work with pressure-vessel (non-NixOS-specific). At least one of the AMD Vulkan drivers - I'm not sure whether it's the open or proprietary one - needs files that pressure-vessel doesn't yet know how to bring in, and I'm waiting for AMD developers to describe exactly what's needed.

The most likely to work is Mesa (AMD or Intel or llvmpipe), and the second-most-likely is NVIDIA proprietary.

> The problem with my build is that, despite having copied the binaries RPATH as it should be, I accidentally added the value to RUNPATH instead, which doesn't affect subsearches.

Right - RPATHs are usually a bad idea, and RUNPATH should usually be used instead, but this is one of the few times it's actually beneficial to have RPATH. Official builds get this almost by mistake, because the binutils in scout is too old to know how to set a RUNPATH anyway :-)

> I tried adding SDL and SDL2 to the provider, but pressure-vessel doesn't copy them anyway

Correct. Unlike the LD_LIBRARY_PATH runtime, pressure-vessel only takes libraries from the graphics-stack-provider (usually the host) if they are needed by the graphics stack, so non-graphics libraries like SDL and libcurl are exclusively taken from the Steam Runtime. This is deliberate, so that if a native game or a Proton version passes QA on one distribution, it's more likely to work on all the distributions.

Nothing built against soldier should ever need SDL 1.2, it's SDL 2 all the way. The current betas of soldier and scout have the latest upstream release 2.0.14. scout still has SDL 1.2 because that was still a thing in 2012, but it's completely unmaintained.

> weirdly, my thrustmaster t.16000m joystick is showing up as a generic xinput controller in flight simulator 2020

The process of getting joystick detection from the kernel to a Windows game is rather complicated and involves the kernel, two parallel Linux kernel APIs, sometimes SDL, (Proton's patched version of) Wine, and two or more parallel Windows APIs. The exact path taken through the whole system depends on the exact controller in use, the build options for SDL, and if you're *really* unlucky, the order in which the kernel reports device changes. Testing and development focuses on Xbox, Playstation and Steam controllers, so I'm not surprised if there are bugs for flight sticks and other non-gamepads. If you can reproduce the bug with a more conventional distro and official versions of Proton and pressure-vessel, please report it separately (probably in Proton to start with).

> this is with launching only steamvr (not any game), so pressure-vessel isn't used/needed

Please could we stick to pressure-vessel/SteamLinuxRuntime on this issue report? If you're having problems with things that are not pressure-vessel, that seems like a separate issue.
