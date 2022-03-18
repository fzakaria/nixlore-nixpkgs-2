From: "maxice8" <maxice8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuild: 3.7.0 -> 3.9.0
Date: Fri, 18 Mar 2022 21:31:33 +0000
Message-ID: <163248.c1072831748@nixpkgs.nixlore.dev>
In-Reply-To: <163248@nixpkgs.nixlore.dev>
References: <163248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163248#issuecomment-1072831748
X-GitHub-Login: maxice8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I took a less superficial look into the `apkbuild-{cpan,pypi,gem-resolver}` scripts and they literally use a `/usr/bin/<INTERPRETER>` shebang, they are completely non-functional on NixOS since they have been shipped(?)
>
> do we have to run `patchShebangs` especially for these files or is this done automatically as soon we put `perl` into `buildInputs`? Or I guess we'll have to package the perl and ruby scripts using their own packaging function?

adding `perl` to `buildInputs` makes it auto-patch the shebangs, I'm looking into the proper way (NixOS documentation is "suboptimal" in this regard) of adding the perl packages to the shell equivalent of `PATH`
