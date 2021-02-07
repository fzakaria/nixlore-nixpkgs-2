From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi + i915 is not working (again)
Date: Sun, 07 Feb 2021 12:08:33 +0000
Message-ID: <112031.c774663804@nixpkgs.nixlore.dev>
In-Reply-To: <112031@nixpkgs.nixlore.dev>
References: <112031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112031#issuecomment-774663804
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`LIBVA_DRIVER_NAME=i915` where did you find this? `i915` shouldn't be a valid VA-API driver (there are `i965` (older) and `iHD` (newer)).

Both of Intel's VA-API drivers work fine on my system though I have a Kaby Lake CPU, I'm testing on Wayland (except for Chromium), and AFAIK `iHD` still doesn't work for Firefox and Chromium due to their GPU sandboxing (if not disabled).

> Btw, maybe the problem is because of modern hardware - i5-10210U.

Yeah, that's probably part of the problem. And I'm not sure if / how well `i965` supports current CPU generations. 

> Maybe there are some changes in the i915 module

That's also very likely IMO. I had a lot of issues with Intel's f** `i915` kernel module/driver and I'm currently using a fixed/specific kernel version that works fine.

> mpv cant display anything

That's very strange btw. `mpv`+`iHD` should have the highest chances to work and `mpv` supports VA-API very well.

> NixOS, 20.09.2947.2b9daa020d4 (Nightingale)

`nixos-unstable` might be worth a try but it's obviously not guaranteed to improve things.
