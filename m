From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emu2: init at unstable-2020-06-04
Date: Fri, 03 Jul 2020 05:39:20 +0000
Message-ID: <91193.rc449385118@nixpkgs.nixlore.dev>
In-Reply-To: <91193.patch.0bad8bb45b95@nixpkgs.nixlore.dev>
References: <91193@nixpkgs.nixlore.dev> <91193.patch.0bad8bb45b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91193#discussion_r449385118
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/emu2/default.nix b/pkgs/misc/emulators/emu2/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "0d8fb3wp477kfi0p4mmr69lxsbgb4gl9pqmm68g9ixzrfch837v4";
> +  };
> +
> +  patchPhase = ''
> +    sed -i 's@^PREFIX=.*@PREFIX=$(out)/@g' Makefile
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = with stdenv.lib; {
```

And you can remove `lib` argument attr set.
