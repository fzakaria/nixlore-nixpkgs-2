From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Mon, 12 Sep 2022 19:04:56 +0000
Message-ID: <190682.rc968825002@nixpkgs.nixlore.dev>
In-Reply-To: <190682.rc967748794@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.rc967748794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r968825002
X-GitHub-Login: D4ndellion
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

A license is just an attribute set with a pretty name. if you need a custom one [you can do something like what's done in n8n](https://github.com/NixOS/nixpkgs/blob/ac3e43ca8a4f65372657bd9b5c5a28b66921f189/pkgs/applications/networking/n8n/default.nix#L29-L35)

It's not commercially redistributable, and doesn't have a fancy name so it'd just be the same as unfree. (And it doesn't matter much since hydra doesn't build unfree things even if they are redistributable)

I'd just set it to `unfree`
