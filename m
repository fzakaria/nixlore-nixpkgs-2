From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hy.withPackages: override meta.mainProgram
Date: Tue, 18 Oct 2022 22:30:51 +0000
Message-ID: <196384.c1283082302@nixpkgs.nixlore.dev>
In-Reply-To: <196384@nixpkgs.nixlore.dev>
References: <196384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196384#issuecomment-1283082302
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem, that I see with that is, that we are also inheriting the `license` attribute. This means we are effectively stating that this combination of packages has the same license as `hy` itself. I would propose to set the `license` attribute to `null` at least.
> 
> >  passthru = hy.passthru; # so we can call `(hy.withPackages (_: [])).withPackages`, not that this work as expected though
> 
> Should we leave it out until it works then?
> 

Can we filter the license attribute them? Setting it to null can have unintended consequences.
