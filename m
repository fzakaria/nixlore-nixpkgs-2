From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Sat, 29 Jan 2022 00:34:33 +0000
Message-ID: <157056.c1024769778@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#issuecomment-1024769778
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first step of the reasoning is that if you have a bunch of functions you want to use in your NixOS modules, extending the `lib` with those functions seems more natural (to me at least) than putting them in a separate `myLib` and having to remember which one to use (much like you add packages to `pkgs` using overlays instead of making your own `myPkgs`). The last commit allows this scenario to work without having to pass your modified `lib` to `nixosSystem` if you're already calling `lib.nixosSystem`.

But then we're left with an awkward situation where `pkgs.lib != lib`, *and* fixing this situation gives you the ability to implement quick workarounds such as the one illustrated with `lib.licenses.sspl`, just like you can quickly override a broken package without having to use a modified nixpkgs.
