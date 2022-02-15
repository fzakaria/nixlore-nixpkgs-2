From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] JAX ecosystem: `jaxlib` should never be in `propagatedBuildInputs`
Date: Tue, 15 Feb 2022 00:49:45 +0000
Message-ID: <156808.c1039729589@nixpkgs.nixlore.dev>
In-Reply-To: <156808@nixpkgs.nixlore.dev>
References: <156808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156808#issuecomment-1039729589
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> neither does the unfree jaxlibWithCuda

True, although this makes things much easier for end users maintaining their own CI infrastructure. For example, [nixpkgs-upkeep](https://github.com/samuela/nixpkgs-upkeep/) builds `jaxlibWithCuda` automatically and pushes it to [my public cachix cache](https://app.cachix.org/cache/ploop#pull).

> And people easily get that freedom:

Overlays are a constant source of confusion for users (see eg https://discourse.nixos.org/t/what-are-overlays/14680), and are not nearly as ergonomic as simply `jaxlibWithCuda`. At minimum, any solution here must work for users writing one-off scripts with nix-shell shebang lines.

By the way, there is extensive precedent for this pattern in nixpkgs already: `tensorflowWithCuda`, `katagoWithCuda`, `librealsenseWithCuda`, `TheanoWithCuda`, `colmapWithCuda`, etc.
