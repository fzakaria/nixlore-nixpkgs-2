From: "novoxd" <novoxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi + i915 is not working (again)
Date: Tue, 09 Feb 2021 12:29:39 +0000
Message-ID: <112031.c775902700@nixpkgs.nixlore.dev>
In-Reply-To: <112031@nixpkgs.nixlore.dev>
References: <112031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112031#issuecomment-775902700
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu @primeos what the right fellows to also notify this about? 

>Unfortunately that won't help you because your CPU is much more recent and this can even depend on the CPU model. And in my case VA-API always worked (IIRC) but the problem was the the i915 module would crash and not recover (freezing the screen and sometimes also the kernel).

Thanks anyway, even your info about your case and potential problems is really helpful for me. 

>I did a quick search and it looks like i965 will indeed not support any new CPU generations: intel/intel-vaapi-driver#499 (comment)

Tnx! Yep, that is bad to know. There will be a time window before `iHD` will work as good as `i965`. The trick is - some priv version of `i915` + `vaapi i965` worked perfect for me on my arch setup. But after I upgraded it become broken (I wish arch could rollback like nixos). 

Currently I want to try to build `i915` + `vaapi i965` from some commits about of summer time, and see will it work again.
