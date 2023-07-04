From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Tue, 04 Jul 2023 07:34:24 +0000
Message-ID: <238777.c1619679922@nixpkgs.nixlore.dev>
In-Reply-To: <238777@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#issuecomment-1619679922
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though this won't eval currently @ORichterSec
> 
> ```
> 
>        error: undefined variable 'kernel'
> 
>        at /home/raito/.cache/nixpkgs-review/pr-238777-1/nixpkgs/nixos/modules/services/security/esdm.nix:137:34:
> 
>           136|   meta.maintainers = with lib.maintainers; [ orichter thillux ];
>           137|   meta.broken = lib.versionOlder kernel.version "6.3";
>              |                                  ^
> ```

I have removed this line, but kept a similar line in .../esdm_es/default.nix, should do what is required: Mark the kernel module as broken, if an older kernel version than 6.3 is being used, because the aforementioned patches don't work for the prior kernel versions.
Also i have included a patch from the original repo just now for arm64, so that the passthru.tests pass now.
