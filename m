From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: Add option to install the linter
Date: Mon, 21 Mar 2022 18:14:53 +0000
Message-ID: <159997.c1074250057@nixpkgs.nixlore.dev>
In-Reply-To: <159997@nixpkgs.nixlore.dev>
References: <159997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159997#issuecomment-1074250057
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed my approach, because using an option would force everyone that wants to use the linter to build isabelle (and in particular the HOL heap) again. This now allows the user to install the linter and possibly future components with
```
isabelle.withComponents (p: with p; [ isabelle-linter ])
```
This only causes some copying, all build steps are executed in hydra and part of the packages (this is the reason why the build phase for the component is so unusal).
