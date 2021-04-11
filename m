From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scream: 3.4 -> 3.6
Date: Sun, 11 Apr 2021 23:11:55 +0000
Message-ID: <99414.rc611259217@nixpkgs.nixlore.dev>
In-Reply-To: <99414.patch.c219dfc43458@nixpkgs.nixlore.dev>
References: <99414@nixpkgs.nixlore.dev> <99414.patch.c219dfc43458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99414#discussion_r611259217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/scream/default.nix b/pkgs/applications/audio/scream/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "duncanthrax";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "01k2zhfb781gfj3apmcjqbm5m05m6pvnh7fb5k81zwvqibai000v";
> +  };
> +
> +  buildInputs = lib.optional pulseSupport libpulseaudio
> +    ++ lib.optional alsaSupport alsaLib;

```suggestion
  buildInputs = lib.optionals pulseSupport [ libpulseaudio ]
    ++ lib.optionals alsaSupport [ alsaLib ];
```
