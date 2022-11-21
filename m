From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] austin, austin-python, austin-tui: init
Date: Mon, 21 Nov 2022 20:11:19 +0000
Message-ID: <198825.rc1028475230@nixpkgs.nixlore.dev>
In-Reply-To: <198825.rc1027039255@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev> <198825.rc1027039255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825#discussion_r1028475230
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/austin/default.nix b/pkgs/development/tools/profiling/austin/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    pytest
> +  ];
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    NIX_HARDENING_ENABLE="" NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -fPIC" \
> +      pytest -k "not test_cli_permissions"

How do you know that nothing runs in postCheck? How do you know nothing will run in postCheck in the future? This is more fragile for roughly 0 benefits because in this instance it's trivial to run pytest manually.

Happy to migrate this to pytestCheckHook once it supports the features that it would need to support to make using it here not fragile. Right now it would be leaking environment to an unknown amount of other hooks. FWIW installPhase and fixupPhase both run after checkPhase.
