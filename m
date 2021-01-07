From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashup-events: init at it's-complicated
Date: Thu, 07 Jan 2021 09:35:03 +0000
Message-ID: <107182.rc553211478@nixpkgs.nixlore.dev>
In-Reply-To: <107182.patch.28f68fd831ed@nixpkgs.nixlore.dev>
References: <107182@nixpkgs.nixlore.dev> <107182.patch.28f68fd831ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107182#discussion_r553211478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bashup-events/default.nix b/pkgs/development/libraries/bashup-events/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +      }
> +      event on "test event" @2 neat curried
> +      echo event registered
> +      event emit "test event" runtime
> +      exit 1 # fail if emitting event didn't exit clean
> +      EOF
> +    '';
> +  common = { variant, version, branch, rev, hash, fake ? false, keep }: resholvePackage rec {

I would prefer if you moved this into a generic.nix and create a default.nix for 4.4 and a 3.2.nix. This would keep the size of this file down a bit and should make things easier in the future.
