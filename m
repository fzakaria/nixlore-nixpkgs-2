From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Wed, 26 Jul 2023 19:43:17 +0000
Message-ID: <245511.c1652391984@nixpkgs.nixlore.dev>
In-Reply-To: <245511@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#issuecomment-1652391984
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why introduce a new package rather than just adding these tools to ubootTools?

Because they are separate in terms of U-Boot as well. They just target a different side of the deployment. On platform where you prepare images you need `ubootTools` while on target you need `ubootEnvTools`. `ubootTools` are pretty much useless on target and you do not need `ubootEnvTools` outside of the target. We already build multiple packages from the same source with a different configuration. It is true that in this case I am using default configuration (`tools-only_defconfig`) and thus it could be merged and just output env tools to the `env` output. What do you think?

> I'm not convinced by the namespace choices, neither for the fwenv name.

That is up to the discussion. Take it as an initial suggestion. I also kind of like `boot.uboot.env` 😉
