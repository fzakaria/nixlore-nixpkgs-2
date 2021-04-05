From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Mon, 05 Apr 2021 21:04:55 +0000
Message-ID: <115339.c813649288@nixpkgs.nixlore.dev>
In-Reply-To: <115339@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#issuecomment-813649288
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for pointing me to the location of `wrapProgram` and `perlPackages`, I had missed it because I had forgotten to backport the patch that added that line.
> 
> > Is that during `nix-build`, or...? I've got `perl` in `/run/current-system/sw/bin` (and in my tests it gets included even for a very barebones config), so I don't understand how it could trigger in your setup. (I do agree that we shouldn't rely on perl being in user's $PATH, just curious how you're testing to make this happen.)
> 
> The `perl` error happens when I first run `isabelle jedit`. I know this happens when I have a `$HOME/.isabelle` but not `$HOME/.isabelle/Isabelle2021`, but I don't know if that is needed.
> 
> I guess the main difference between our systems is that I _don't_ have `perl` in `/run/current-system/sw/bin`.
> 
> I'm running NixOS 20.09, so I'm guessing that either your test environment somehow adds `perl` to `environment.systemPackages` or that the `master` branch added back `perl` to `environment.systemPackages` in some basic module.
> 
> > As for the directory creation problem, it isn't something I've hit, either. I'd like to fix it though, is there anything unusual about your setup that could cause it? Are you using `home-manager` or something?
> 
> Not that I can think of. Note that I already had `$HOME/.isabelle` and `Isabelle2016-1` and `Isabelle2017` subdirectories, but I didn't have a `Isabelle2021` subdirectory, but I don't know if that is related...
> 
> To be honest it seems like a weird error, why would creating a directory fail? Permissions and ownership seem perfectly fine.
> The only thing I've noticed is that when I ran into those failures, Isabelle was trying to create directories without having created the parent directories first. But I still think it's weird that nobody else noticed this issue before...

I just tried to reproduce this situation on my side and failed. If it's consistent, maybe you could try to capture an strace?
