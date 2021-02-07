From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi + i915 is not working (again)
Date: Sun, 07 Feb 2021 12:54:04 +0000
Message-ID: <112031.c774669691@nixpkgs.nixlore.dev>
In-Reply-To: <112031@nixpkgs.nixlore.dev>
References: <112031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112031#issuecomment-774669691
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you pls share it?

Unfortunately that won't help you because your CPU is much more recent and this can even depend on the CPU model. And in my case VA-API always worked (IIRC) but the problem was the the `i915` module would crash and not recover (freezing the screen and sometimes also the kernel).

> Anyway, with correct LIBVA_DRIVER_NAME=i965 the result is the same.

I did a quick search and it looks like `i965` will indeed not support any new CPU generations: https://github.com/intel/intel-vaapi-driver/issues/499#issuecomment-638556599

So unfortunately it seems like your only hope is the `iHD` VA-API driver.

> nixos-unstable might be worth a try but it's obviously not guaranteed to improve things.

If you really need working VA that might be your best bet.
