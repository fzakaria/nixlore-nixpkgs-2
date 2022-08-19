From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Fri, 19 Aug 2022 11:55:39 +0000
Message-ID: <176557.rc950113757@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc950055404@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc950055404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r950113757
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
> @@ -38,6 +38,12 @@ directory.
> [...]
> +definitions from the [`interactive` submodule](#opt-interactive). This gives you
> +a more usable, graphical, but slightly different configuration.
> +
> +To run only the regular configuration, build the `<test>.driver` attribute
> +instead, and call it with the flag `result/bin/nixos-test-driver --interactive`.
> +
> +You can add your own interactive-only test configuration by adding extra
> +configuration to the [`interactive` submodule](#opt-interactive).

`.driverInteractive` is specifically for troubleshooting the user's tests, so it is a public interface.

So there's three ways to run a test
 - regular configuration, non-interactive
 - regular configuration, interactive
 - interactive configuration, interactive

I considered adding this table, but I find the cell contents too vague and messy.

|                                           | regular mode              | `--interactive` mode                                      |
|-------------------------------------------|---------------------------|-----------------------------------------------------------|
| regular configuration                     | `nix-build --no-out-link` | `nix-build -A nixosTests.<name>.driver` + `--interactive` |
| graphical and `interactive` configuration | not useful                | `nix-build -A nixosTests.<name>.driverInteractive`        |

The underlying problem is that we have two uses of "interactive" that aren't quite the same.
 - interactive configuration: a graphical qemu among other things
 - running the driver interactively: with `--interactive`, which is also implied by `.driverInteractive`.

I'd like for this to be improved, but this is all pre-existing and I'll consider it out of scope for this PR.
