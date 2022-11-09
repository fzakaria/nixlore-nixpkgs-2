From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Wed, 09 Nov 2022 12:39:07 +0000
Message-ID: <184833.c1308690859@nixpkgs.nixlore.dev>
In-Reply-To: <184833@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#issuecomment-1308690859
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr, thanks for your review!

> Considering the reliance on HW-accelerated graphics being configured and working during such a critical step, this would also need to ensure there is robustness and will still work if HW-acceleration is broken in any way.
> 
> When evaluating options for Mobile NixOS, `osk-sdl` was rejected since it relies on SDL2, which can't work without HW acceleration (I'd be glad to be proven wrong!). This could leave users in a tough situation to resolve.
> 
> Note: I understand that with the password agent interface, it can fallback to text. Though falling back to text with a device that has no physical keyboard can lead to some awkwardness.

I agree there's risk of awkwardness in the case of HW-acceleration brokeness and no other boot options. `osk-sdl` is just one LUKS decryption option amongst, which users could opt-into, perhaps with other password agents, such as FIDO or TPM2.

osk-sdl is packaged for AUR, Debian/Ubuntu and PostmarketOS, and it'd be great if NixOS offered that functionality gap.
