From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Tue, 26 Sep 2023 17:21:02 +0000
Message-ID: <254813.rc1337554450@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1337554450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rosenpass/default.nix b/pkgs/tools/networking/rosenpass/default.nix
> @@ -1,79 +1,46 @@
> [...]
> -  # new threads (which is used by `cargo test`) to be _big enough_
> -  RUST_MIN_STACK = 8 * 1024 * 1024; # 8 MiB
> +  # liboqs requires quite a lot of stack memory, thus we adjust
> +  # Increase the default stack size picked for new threads (which is used
> +  # by `cargo test`) to be _big enough_.
> +  # Only set this value for the check phase (not as an environment variable for the derivation),
> +  # because it is only required in this phase.
> +  preCheck = "export RUST_MIN_STACK=${builtins.toString (8 * 1024 * 1024)}"; # 8 MiB

```suggestion
  # liboqs requires quite a lot of stack memory, thus we adjust
  # the default stack size picked for new threads (which is used
  # by `cargo test` in checkPhase only) to be _big enough_.
  preCheck = ''
    export RUST_MIN_STACK=${toString (8 * 1024 * 1024)}
  '';
```
