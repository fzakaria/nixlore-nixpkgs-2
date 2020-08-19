From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: init at unstable-2019-04-14
Date: Wed, 19 Aug 2020 12:27:48 +0000
Message-ID: <91766.rc472990030@nixpkgs.nixlore.dev>
In-Reply-To: <91766.patch.e20e2d4e740a@nixpkgs.nixlore.dev>
References: <91766@nixpkgs.nixlore.dev> <91766.patch.e20e2d4e740a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91766#discussion_r472990030
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    rev = "0ed729b46739e3df5e111c6fa4d548fde2d3b891";
> +    sha256 = "1pc6lg2qp6xh7ahs5d5pb63ms4h2dz7ryp3c7mci4g37gbwbsj5b";
> +  };
> +
> +  buildInputs = [
> +    SDL
> +    jack2
> +  ] ++ stdenv.lib.optional stdenv.isDarwin Foundation;

See above.
```suggestion
  ]
  ++ stdenv.lib.optional stdenv.isDarwin Foundation
  ++ stdenv.lib.optional stdenv.isLinux jack2;
```
