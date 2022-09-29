From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: "infinite recursion encountered" if config.checkMetaRecursively
Date: Thu, 29 Sep 2022 20:38:53 +0000
Message-ID: <193296.c1262789373@nixpkgs.nixlore.dev>
In-Reply-To: <193296@nixpkgs.nixlore.dev>
References: <193296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193296#issuecomment-1262789373
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice that the failure is only reproducible when both `checkMeta` and `checkMetaRecursively` are enabled. I guess this is because the dependency tree has some cyclic dependency somehow, but due to laziness it is only exposed through the combination of both options. Since the only relevant #191171 changed the default of `checkMeta`, I have the strong supposition that both options never truly worked together.

@raboof how did you find that `checkMetaRecursively` option, and what exactly do you need it for? As far as I can see, it is used nowhere in nixpkgs and also undocumented. I am therefore inclined to remove it.
