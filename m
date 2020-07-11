From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkBasalt: init at 0.3.2.2
Date: Sat, 11 Jul 2020 13:49:40 +0000
Message-ID: <92401.c657065531@nixpkgs.nixlore.dev>
In-Reply-To: <92401@nixpkgs.nixlore.dev>
References: <92401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92401#issuecomment-657065531
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar After coming back to this to update it to 0.3.2.2, I'm not really sold on the idea of using separate packages. It requires more patching just so the two packages can be installed together. I think it would make sense to use separate packages if all the required functionality was provided by just one package, but vkBasalt is designed with the intention that you have both builds on a 64bit system. I'm leaving it with the separate package approach for now, but I have the single package approach up in my [NUR repo](https://github.com/MetaDark/nur-packages/blob/0594e8078d1195bc52cb5bccea47ff3e5d57a619/pkgs/tools/graphics/vkBasalt/default.nix) for comparison.

**EDIT**: I noticed that you mention that we don't need multilib, do you mean using something like `multiStdenv`? Since I'm building both packages with platform specific stdenvs, just linking the 32bit layer into the 64bit one.
