From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] perlPackages.Mojolicious: 8.71 -> 9.10
Date: Fri, 05 Mar 2021 03:36:45 +0000
Message-ID: <114065.c791127599@nixpkgs.nixlore.dev>
In-Reply-To: <114065@nixpkgs.nixlore.dev>
References: <114065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114065#issuecomment-791127599
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @stigtsp @SuperSandro2000 would a `perlPreHook = lib.optionalString stdenv.isDarwin "export LD=$CC"` also work for `perlPackages.PerlIOLayers`? I realise the `-mmacosx-version-min=10.12` is meant for the compiler, not linker.
> 
> Can we set it for both Linux and Darwin? Not sure how perlPackages works but I could try to build it.

Yes, it should just be a `perlPreHook = "export LD=$CC";` then.  I think this is fine since the actual source of the error comes from [`ExtUtils::CBuilder`](https://metacpan.org/source/AMBS/ExtUtils-CBuilder-0.280236/lib%2FExtUtils%2FCBuilder%2FPlatform%2Fdarwin.pm) when it inspects the perl `Config.pm` for applicable flags.

Let me spin that change off into a separate PR since that will rebuild a few more packages unrelated to Mojo (like `perlPackages.PDL` which is somewhat big...)
