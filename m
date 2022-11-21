From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 21 Nov 2022 22:12:19 +0000
Message-ID: <201562.rc1028561752@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1028273601@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1028273601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1028561752
X-GitHub-Login: jdbaldry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
> @@ -0,0 +1,77 @@
> [...]
> +      '';
> +      example = {
> +        options.utc = false;
> +      };
> +      type = types.attrs;
> +    };
> +
> +    flagfile = mkOption {

Much clearer, thanks for explaining and reading through my long message!

To allow complete configuration of `osqueryd` and `osqueryi` we need both a configuration file and command line options because most configuration cannot be specified in the configuration file.

Implementation wise, I think putting the command line options into a `flagfile` or concatenating them into the `execStart` shell args is a matter of preference. I would personally find the `flagfile` easier to read but I'm happy with either.

I agree that exposing the `flagfile` path as a module option is unnecessary and, if I think back on developing this module, resulted from wanting to share that `flagfile` with the `osqueryi` binary in the tests. I think if I pack the command line options into a derivation, that derivation can be used in the test instead of peaking at the option.


In terms of adding flags as module options. I could be convinced that it is worthwhile to promote some and leave the rest to `extraFlags`. 
Do you think we should use the heuristic of "important" vs. "less important"?
Another option is to promote any flags that rely on the FHS. It feels more easily decided but I'm not sure it's that useful.

I haven't used osquery a great deal yet so I haven't really worked out which flags are the most important to me. I perhaps mistakenly assumed that the options exposed by the previous implementation of this module were there as they happened to be useful to the previous maintainer's config rather than being strictly more important.

Assuming that we will at some point accept a request to provide first class options for some flags, it makes sense to bake that into the interface from the start rather having a breaking change in the future or having to support two separate mechanisms. 

If you're still keen on the first class options, I'll make the changes and update the `runtimeValue` function to support determining the correct value from the hierarchy of:
1. flags set in the configuration file `options` key
1. flags set in `extraFlags`
1. flags set in first class module options
Possibly also including an application default.

One wrinkle is that a user could specify a different configuration file path to override the use of the configuration file derivation but that would be no different to them using an alternative configuration plugin which we also wouldn't be able to inspect.
I think I can the usage of the `runtimeValue` function depend on the user using the filesystem config plugin and the configuration file in the derivation and skipping any tasks derived from those functions otherwise.
