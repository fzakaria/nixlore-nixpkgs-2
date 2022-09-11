From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Sun, 11 Sep 2022 12:25:24 +0000
Message-ID: <190682.rc967819005@nixpkgs.nixlore.dev>
In-Reply-To: <190682.rc967748794@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.rc967748794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r967819005
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      and out-of-the-box support for the major mudlibs, of which the commented
> +      source body has been pretty much completed. During the course of work
> +      a lot of bug fixes and improvements found their way into the driver - much
> +      more than originally expected, and definitely enough to make LDMud
> +      a driver in its own right.
> +    '';
> +    # See https://github.com/ldmud/ldmud/blob/master/COPYRIGHT
> +    license = licenses.free;

@viraptor This is definitely outside my wheelhouse and I could use some advice. I think there are three options:

* Keep it as is
  * _Upsides:_ the upstream license allows redistribution which seems most important for the nixpkgs context, and we don't litter the licenses metadata with a one-off license just for LD.
  * _Downsides:_ the upstream license isn't FSF blessed and the non-commercial aspect isn't well represented in the package metadata.
* Add a special license just for LDMud (`licenses.ldmud`?)
  * _Upsides:_ fully captures the LDMud specific constraints from the upstream copyright.
  * _Downsides:_ I can't image other packages will use this license, so there's some Nixpkgs-wide bloat.
* Switch it to a non-free package
  * _Upsides:_ resolves the situation without Nixpkgs bloat.
  * _Downsides:_ other than the non-commercial constraint LDMud is what I'd consider free software in the sense we can modify it, redistribute it, etc. It would be a shame to have no binary builds and an extra hurdle for users to jump through
  
What do others think? Is there someone in particular well suited to give guidance here we could tag in?

Thanks!
