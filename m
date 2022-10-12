From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 22.1.7 -> 22.2.1
Date: Wed, 12 Oct 2022 19:40:01 +0000
Message-ID: <195687.rc993831721@nixpkgs.nixlore.dev>
In-Reply-To: <195687.rc993696550@nixpkgs.nixlore.dev>
References: <195687@nixpkgs.nixlore.dev> <195687.rc993696550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195687#discussion_r993831721
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -5,9 +5,10 @@
>  , llvmPackages, libffi, libomxil-bellagio, libva-minimal
>  , libelf, libvdpau
>  , libglvnd, libunwind
> -, vulkan-loader
> +, vulkan-loader, glslang
>  , galliumDrivers ? ["auto"]
>  , vulkanDrivers ? ["auto"]
> +, videoCodecs ? [ "h264dec" "h264enc" "h265dec" "h265enc" "vc1dec" ]

I would guess people would either want to disable or enable all encumbered codecs but I do not have a preference.

More than that, I worry about this list getting desynchronized. Especially when I did not see any mention of this change in the release notes, and was only aware of it because someone on GNOME IRC posted a link about Fedora dealing with this.

But I am not sure how to solve that other than asking upstream to add `do-not-care-about-stupid-american-laws' option to the [option](https://gitlab.freedesktop.org/mesa/mesa/-/blob/0c87909bcfeb2283d4326ef8a411598872802486/meson_options.txt#L541).

Or adding a `passthru.tests` script checking that the value we are passing includes all the listed options similarly to what we do e.g. in [fwupd](https://github.com/NixOS/nixpkgs/blob/e6896c17ca6d7897683eff69290b4dc1eb58a8b5/pkgs/os-specific/linux/firmware/fwupd/default.nix#L363-L383).
