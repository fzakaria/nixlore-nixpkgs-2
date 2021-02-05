From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: Add fishEnvPreInit option
Date: Fri, 05 Feb 2021 01:12:01 +0000
Message-ID: <111978.rc570653518@nixpkgs.nixlore.dev>
In-Reply-To: <111978.patch.5b74255d320d@nixpkgs.nixlore.dev>
References: <111978@nixpkgs.nixlore.dev> <111978.patch.5b74255d320d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111978#discussion_r570653518
X-GitHub-Login: cole-h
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

Why not just make this basically `with types; nullOr lines` and let the user handle everything they need to? Seems kinda restrictive if you can only choose one path, rather than being able to do whatever they want in the preinit (e.g. setting up `fenv` and then using it to source `"${nix}/etc/profile.d/nix-daemon.sh"` as in your example).

Basically, I'm imagining:

```nix
# [snip]
, fishEnvPreInit ? null
}:

# [snip]

${if (fishEnvPreInit != null) then ''
and begin
  ${fishEnvPreinit}
end
'' else ''
and test -f /etc/fish/nixos-env-preinit.fish
and source /etc/fish/nixos-env-preinit.fish
''}
```

which would be much more flexible, IMO.
