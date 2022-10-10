From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] RFC: nixos/release: Make aarch64-linux a supported system again
Date: Mon, 10 Oct 2022 21:55:08 +0000
Message-ID: <193600.c1273852049@nixpkgs.nixlore.dev>
In-Reply-To: <193600@nixpkgs.nixlore.dev>
References: <193600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193600#issuecomment-1273852049
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `-small` won't work as suggested in this PR, because some of the channel-critical tests won't evaluate:
> 
> ```
> in job ‘nixos.tests.installer.separateBoot.aarch64-linux’:
> error: Non-EFI boot methods are only supported on i686 / x86_64
> 
> in job ‘nixos.tests.installer.lvm.aarch64-linux’:
> error: Non-EFI boot methods are only supported on i686 / x86_64
> 
> in job ‘nixos.tests.installer.simple.aarch64-linux’:
> error: Non-EFI boot methods are only supported on i686 / x86_64
> ```

They are not part of the tested set, so primarily noise. I'm not sure how I could match the system in this attribute set:

https://github.com/NixOS/nixpkgs/blob/a7582289f5df0ae48af4b6d291da2c0684b73d2c/nixos/release-small.nix#L48-L53

I think it could be ok to leave this as is.

> I assume that the jobset is just for evaluation checks, so I cancelled the builds.

Yeah, eval seems to have worked just fine. Is this good enough as is?
