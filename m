From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pico-sdk: Make full SDK available
Date: Sat, 22 Jun 2024 23:08:52 +0000
Message-ID: <260566.c2184235925@nixpkgs.nixlore.dev>
In-Reply-To: <260566@nixpkgs.nixlore.dev>
References: <260566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260566#issuecomment-2184235925
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding @emilytrau as she might have some good guidance w.r.t. to embedded libraries and as she is also maintainer of `pioasm` which somewhat overlaps with this package.

It looks like we have multiple needs w.r.t. the pico-sdk and also addressing #175297

  * Need for binaries provided by the sdk such as `pioasm` and `elf2uf2`
  * Development: The minimal `pico-sdk` without any submodules (but also not super-useful without these).
  * (FYI: The submodules of pico-sdk can be found here in https://github.com/raspberrypi/pico-sdk/tree/master/lib )
  * Some common submodules are typically needed such as `tinyusb` and `lwip`.
  * other submodules such as [btstack](https://github.com/bluekitchen/btstack) or [cyw43-driver](https://github.com/georgerobotics/cyw43-driver) have an license that looks mostly MIT-like, but have a clause with a [commercial clause](https://github.com/georgerobotics/cyw43-driver/blob/7ee0b7bd4a4fd13b5e03a0bab7f80491ae37e9ab/LICENSE#L29) ... [unless used with the RP2040](https://github.com/georgerobotics/cyw43-driver/blob/7ee0b7bd4a4fd13b5e03a0bab7f80491ae37e9ab/LICENSE.RP#L4-L6) when it seems entirely free to use. Not sure what to make of it, but folks with license experience can probably clear this up. In any case, some of these modules have different licenses, so that needs to be captured in license metadata.
  * Maybe sub-packages `pico-sdk.tools` (with pioasm and elf2uf2), `pico-sdk`, `pico-sdk.tinyusb` would be an answer ? (Though sounds somewhat complicated).

I don't have much experience with good practices in nix packaging, so leaving it to the experts.

I think there is value in merging this very PR now and iterate (this one is already stalling 8 months) so that it is actually possible to implement things for the Raspberry Pi Pico on NixOS (I just [tried that](https://github.com/hzeller/rp2040-nix-template) and right now the sdk is not very useful as one would like to have usb).

Then implement the improvements to be discussed here or in the referenced bug on top.
