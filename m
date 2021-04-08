From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: isl: make musl/bootstrap package bit-by-bit reproducible
Date: Thu, 08 Apr 2021 16:38:02 +0000
Message-ID: <106587.c815972302@nixpkgs.nixlore.dev>
In-Reply-To: <106587@nixpkgs.nixlore.dev>
References: <106587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106587#issuecomment-815972302
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CPU machine type could be the problem after all. I executed `nix-build --check '/nix/store/lj2z3sfxqcr3q3lp0q97lixlags3g1wn-isl-0.20.drv'` on a [PC Engines APU2](https://www.pcengines.ch/apu2.htm) (AMD GX-412TC SOC) which passes just fine. My previous comment was referencing builds executed on an Intel machine. Logs for the check run using the APU2:

- [Hydra build log][lj2z3sfxqcr3q3lp0q97lixlags3g1wn-cache]
- [Local build log][lj2z3sfxqcr3q3lp0q97lixlags3g1wn-check] (`nix-build --check`)
- [Difference between both logs][lj2z3sfxqcr3q3lp0q97lixlags3g1wn-diffoscope]

[lj2z3sfxqcr3q3lp0q97lixlags3g1wn-cache]: https://cache.nixos.org/log/lj2z3sfxqcr3q3lp0q97lixlags3g1wn-isl-0.20.drv
[lj2z3sfxqcr3q3lp0q97lixlags3g1wn-check]: https://gist.github.com/veehaitch/eb9f4fe781fea309e4dcff4f6241c010/raw/cbe77cd787243bf8b199a2f2818ca0fcd8af9f8a/lj2z3sfxqcr3q3lp0q97lixlags3g1wn-isl-0.20.drv.check.log
[lj2z3sfxqcr3q3lp0q97lixlags3g1wn-diffoscope]: https://htmlpreview.github.io/?https://gist.githubusercontent.com/veehaitch/eb9f4fe781fea309e4dcff4f6241c010/raw/cbe77cd787243bf8b199a2f2818ca0fcd8af9f8a/lj2z3sfxqcr3q3lp0q97lixlags3g1wn-diffoscope-report.html
