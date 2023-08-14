From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teensy-cmake-macros: init at unstable-2023-04-15
Date: Mon, 14 Aug 2023 20:04:03 +0000
Message-ID: <248797.rc1293916605@nixpkgs.nixlore.dev>
In-Reply-To: <248797.r1577562244@nixpkgs.nixlore.dev>
References: <248797@nixpkgs.nixlore.dev> <248797.r1577562244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248797#discussion_r1293916605
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/teensy-cmake-macros/default.nix b/pkgs/development/libraries/teensy-cmake-macros/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "teensy-cmake-macros";
> +    rev = "dc401ed23e6e13a9db3cd2a65f611a4738df3b0e";
> +    hash = "sha256-E+BOlsCJtOScr3B5GSv1WM6rFv6cFYvm/iJ893fsmXM=";
> +  };
> +
> +  propagatedBuildInputs = [ cmake pkg-config ];
> +
> +  setupHook = ./setup-hook.sh;

I suggest you to put this in a passthru.
Look at our code packaging Zig 0.11 as an example.
