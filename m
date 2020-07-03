From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emu2: init at unstable-2020-06-04
Date: Fri, 03 Jul 2020 05:38:07 +0000
Message-ID: <91193.rc449384816@nixpkgs.nixlore.dev>
In-Reply-To: <91193.patch.0bad8bb45b95@nixpkgs.nixlore.dev>
References: <91193@nixpkgs.nixlore.dev> <91193.patch.0bad8bb45b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91193#discussion_r449384816
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/emu2/default.nix b/pkgs/misc/emulators/emu2/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo   = "emu2";
> +    rev    = "f9599d347aab07d9281400ec8b214aabd187fbcd";
> +    sha256 = "0d8fb3wp477kfi0p4mmr69lxsbgb4gl9pqmm68g9ixzrfch837v4";
> +  };
> +
> +  patchPhase = ''
> +    sed -i 's@^PREFIX=.*@PREFIX=$(out)/@g' Makefile
> +  '';

```suggestion
  makeFlags = [ "PREFIX=$(out)" ];
```
