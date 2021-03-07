From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Sun, 07 Mar 2021 11:03:05 +0000
Message-ID: <102341.c792258327@nixpkgs.nixlore.dev>
In-Reply-To: <102341@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#issuecomment-792258327
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the zen kernel doesn't ship the patches anymore.
> 
> You shouldn't need any special patches though, we could just build anbox/android support into our regular kernels. When I tested this back in december, anbox simply worked after mounting the binderfs IIRC.
> The zen patches were for building the android stuff as a module instead of baking it in AFAICT.

Yes, this is all correct. I think the preference was to have it built as a module to theoretically reduce attack surface on kernel of users who don't use anbox. It looks like there have previously been a couple of CVEs for these subsystems. Maybe it is better to leave this open for now, but it works as-is if someone wants to pick it themselves.
