From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: Add fishEnvPreInit option
Date: Fri, 05 Feb 2021 01:28:20 +0000
Message-ID: <111978.rc570659539@nixpkgs.nixlore.dev>
In-Reply-To: <111978.rc570653518@nixpkgs.nixlore.dev>
References: <111978@nixpkgs.nixlore.dev> <111978.rc570653518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111978#discussion_r570659539
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -16,11 +16,18 @@
> [...]
>  , nixosTests
>  , useOperatingSystemEtc ? true
> +  # A path to a file to source early during initialization to set up the environment.
> +  # In particular, if this file defines NIX_PROFILES then fish can set up its function,
> +  # completion, and conf.d paths accordingly. If set to an attrset with `bash = true` the
> +  # file will be interpreted as a bash file and parsed with fishPackages.foreign-env.
> +  # Note: This path is not copied into the nix store but is referenced directly.
> +, fishEnvPreInit ? { path = "/etc/fish/nixos-env-preinit.fish"; bash = false; }

I was originally going to do it that way, but I decided it was a bit onerous for people to handle `fenv` themselves. I suppose another option is to do something like

```nix
  # An optional string containing Fish code that initializes the environment.
  # This is run at the very beginning of initialization. If it sets $NIX_PROFILES
  # then Fish will use that configure its function, completion, and conf.d paths.
  # For example:
  #   fishEnvPreInit = "source /etc/fish/my-env-preinit.fish";
  # It can also be a function that takes one argument, which is a function that
  # takes a path to a bash file and converts it to fish. For example:
  #   fishEnvPreInit = source: source "${nix}/etc/profile.d/nix-daemon.sh";
, fishEnvPreInit ? null
```

This way I can still hide the fenv complexity from the user.
