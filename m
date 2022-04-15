From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Fri, 15 Apr 2022 14:37:47 +0000
Message-ID: <119132.c1100147551@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-1100147551
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased ontop of latest master and added an updateScript. I already tested it for the 2.1.0-beta.3 update und running `nix run .#mobilizon.updateScript` mostly works. Unfortunately https://github.com/NixOS/nixpkgs/pull/119132/commits/93a3a3b114c9f93225dfd98b18c4fcd4a3a87a27 currently breaks yarn2nix (and probably a lot more).

2.1.0-beta.3 almost works, but I'm seeing this error in the last derivation:
```
mobilizon> unpacking sources
mobilizon> unpacking source archive /nix/store/kajn8pqs91mgidvy475505kb3zw5mywl-source
mobilizon> source root is source
mobilizon> patching sources
mobilizon> configuring
mobilizon> warning: the VM is running with native name encoding of latin1 which may cause Elixir to malfunction as it expects utf8. Please ensure your locale is set to UTF-8 (which can be verified by running "locale" in your shell)
mobilizon> building
mobilizon> warning: the VM is running with native name encoding of latin1 which may cause Elixir to malfunction as it expects utf8. Please ensure your locale is set to UTF-8 (which can be verified by running "locale" in your shell)
mobilizon> ERROR! the application :mime has a different value set for key :types during runtime compared to compile time. Since this application environment entry was marked as compile time, this difference can lead to different behaviour than expected:
mobilizon>   * Compile time value was not set
mobilizon>   * Runtime value was set to: %{"application/activity+json" => ["activity-json"], "application/jrd+json" => ["jrd-json"], "application/ld+json" => ["activity-json"], "application/xrd+xml" => ["xrd-xml"]}
mobilizon> To fix this error, you might:
mobilizon>   * Make the runtime value match the compile time one
mobilizon>   * Recompile your project. If the misconfigured application is a dependency, you may need to run "mix deps.compile mime --force"
mobilizon>   * Alternatively, you can disable this check. If you are using releases, you can set :validate_compile_env to false in your release configuration. If you are using Mix to start your system, you can pass the --no-validate-compile-env flag
mobilizon> 
mobilizon> 14:33:52.560 [error] Task #PID<0.272.0> started from #PID<0.94.0> terminating
mobilizon> ** (stop) "aborting boot"
mobilizon>     (elixir 1.13.4) Config.Provider.boot/2
mobilizon> Function: &:erlang.apply/2
mobilizon>     Args: [#Function<1.84261748/1 in Mix.Tasks.Compile.All.load_apps/3>, [mime: nil]]
mobilizon> ** (EXIT from #PID<0.94.0>) an exception was raised:
mobilizon>     ** (ErlangError) Erlang error: "aborting boot"
mobilizon>         (elixir 1.13.4) Config.Provider.boot/2
```
I managed to fix this error with a patch, but that is very likely not what we want here: https://github.com/erictapen/nixpkgs/tree/mobilizon
