From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbqn: init at unstable-2021-09-03
Date: Sun, 26 Sep 2021 21:30:33 +0000
Message-ID: <139572.rc716264710@nixpkgs.nixlore.dev>
In-Reply-To: <139572.r763735286@nixpkgs.nixlore.dev>
References: <139572@nixpkgs.nixlore.dev> <139572.r763735286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139572#discussion_r716264710
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dbqn/default.nix b/pkgs/development/interpreters/dbqn/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    # script interpreter
> +    makeWrapper "${lib.getBin java}/bin/java" "$out/bin/dbqn" \
> +      --add-flags "-jar $out/share/dbqn/BQN.jar -f"
> +
> +    # repl
> +    makeWrapper "${lib.getBin java}/bin/java" "$out/bin/dbqn-repl" \
> +      --add-flags "-jar $out/share/dbqn/BQN.jar -r"
> +  '' + lib.optionalString useNativeImage ''

These tests are mutually exclusive. 
It is more clear and idiomatic to use the  `if-then-else` construct instead of two `optionalString`s that will never be mutually true.
