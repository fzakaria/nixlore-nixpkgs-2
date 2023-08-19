From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teensy-cmake-macros: init at unstable-2023-04-15
Date: Sat, 19 Aug 2023 14:23:56 +0000
Message-ID: <248797.rc1299197212@nixpkgs.nixlore.dev>
In-Reply-To: <248797.rc1299195823@nixpkgs.nixlore.dev>
References: <248797@nixpkgs.nixlore.dev> <248797.rc1299195823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248797#discussion_r1299197212
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/teensy-cmake-macros/default.nix b/pkgs/development/embedded/teensy-cmake-macros/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-E+BOlsCJtOScr3B5GSv1WM6rFv6cFYvm/iJ893fsmXM=";
> +  };
> +
> +  propagatedBuildInputs = [ cmake pkg-config ];
> +
> +  passthru = {
> +    hook = ./setup-hook.sh;
> +  };

And write something like

```nix
{ lib
, makeSetupHook
, teensy-cmake-macros
}:

makeSetupHook {
  name = "teensy-cmake-macros-hook";

  propagatedBuildInputs = [ teensy-cmake-macros ];

  passthru = { inherit teensy-cmake-macros; };

  meta = {
    description = "A setup hook for teensy-cmake-macros";
    inherit (teensy-cmake-macros.meta) maintainers platforms broken;
  };
} ./setup-hook.sh
```
