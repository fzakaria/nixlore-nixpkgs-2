From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Start decoupling X and graphics support with `videoDrivers`
Date: Fri, 01 Apr 2022 07:36:30 +0000
Message-ID: <153808.c1085536788@nixpkgs.nixlore.dev>
In-Reply-To: <153808@nixpkgs.nixlore.dev>
References: <153808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153808#issuecomment-1085536788
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like looking at this one before the other bigger PR. Have you considered a more option based approach?

I'd like to be able to do:
```
# based on hostname
hardware.drivers.radeon.enable = true;
hardware.drivers.amdvlk.enable = true;

# based on different hostname (or includes or however you organize nix config)
hardware.drivers.nvidia.enable = true;
# the nvidia module options would then just be under hardware.drivers.nvidia
```

But I'm wondering if I'm missing a reasoning behind this string-y API? Is it just historical?
