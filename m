From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Fri, 19 Aug 2022 10:39:00 +0000
Message-ID: <176557.rc950055404@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r950055404
X-GitHub-Login: fricklerhandwerk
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

Not sure if I read the code correctly, but `driverInteractive` seems to be only used internally. If that's true it should not even be mentioned here.
```suggestion
You can add your own interactive-only test configuration by adding extra
configuration to the [`interactive` submodule](#opt-interactive).

It will be combined with the regular test configuration, and provides a more convenient, graphical test environment.

To run the regular configuration interactively, build the `<test>.driver` attribute
instead, and call it with the `interactive` flag. For example:

    result/bin/nixos-test-driver --interactive

```
