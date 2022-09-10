From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Sat, 10 Sep 2022 18:20:30 +0000
Message-ID: <190682.rc967686817@nixpkgs.nixlore.dev>
In-Reply-To: <190682.patch.0650000314d6@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.patch.0650000314d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r967686817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  # files to the src root, or it copies pre-generated vendored copies to the src
> +  # root.
> +  #
> +  # We always have autoconf and a nice stdenv autoreconfHook we can use, but only
> +  # when configure.ac is in the expected place in the srcroot. Symlink to the
> +  # rescue.
> +  preAutoreconf = ''
> +    ln --force --symbolic ./autoconf/configure.ac ./

```suggestion
    ln -fs ./autoconf/configure.ac ./
```
