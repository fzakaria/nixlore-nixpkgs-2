From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wine-wayland: added derivation for building the experimental Wayland driver for Wine
Date: Fri, 14 Jan 2022 15:38:24 +0000
Message-ID: <153932.c1013232106@nixpkgs.nixlore.dev>
In-Reply-To: <153932@nixpkgs.nixlore.dev>
References: <153932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153932#issuecomment-1013232106
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice work. I think however if you move the overrides from `wayland.nix` into `base.nix` your patch will be much cleaner and a lot more future proof.
> 
> I imagine wayland support will make it into other variants some day, so we probably just want a new entry in `supportFlags` for it.

I did try that beforehand, the reason I decided against it was that it caused massive rebuilds, for every wine variant and every package which has wine as a dependency, regardless of the variant. You can see this through the flags that ofborg added before today's force push (which amended this). I decided to separate it in this fashion to reduce that. If you believe that moving the changes to `base.nix` would be better for the reasons you specified, I can go back to that approach.
