From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 21 Nov 2022 20:03:20 +0000
Message-ID: <201562.rc1028469301@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1028273601@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1028273601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1028469301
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

I'm not certain I understand the question, sorry!

Do you mean "Why expose this option at all?".

Maybe it's useful for me to elaborate on my thoughts for the options interface of this module. These are probably things I should also commit as comments if you agree with them. Or if you don't, we'll add document whatever we do agree on :) 

As I understand it, all configuration of osquery binaries comes through flags via the Google flags package. These flags can be either:
- in the configuration file under the `options` key
- in the flagfile specified by the special `--flagfile` command line option
- passed as individual command line options.

There is higher precedence given to flags provided in the configuration file but not all flags can be specified there. Some, like the path to the configuration file or the configuration plugin must be specified in either the flagfile or as individual command line options.

I wanted the entire configuration of osquery to be exposed to the user with as few module options as possible.
I felt that the simplest way of passing all of the flags is through the `flagfile` and the `flags` module option, simplifying our execStart to just `osquery --flagfile /path/to/flagfile`.
I've included the `flagfile` module option so that users can control this location if they choose and also to be able to specify the same flags to the `osqueryi` process in tests.
Finally, the `config` option facilitates `schedule` configuration and the other aspects of the `osqueryd` configuration not controlled by flags. It can be used for setting flags if desired.

I've seen that in modules like the one for Prometheus, maintainers have painstakingly translated the Prometheus configuration file format into documented module options. I guess people find this to be a valuable addition but I would imagine it is also a lot of work to maintain that between versions. Instead, I've opted to provide the bare minimum options that expose the entire configuration to users.

I was avoiding setting default values and using application defaults so that there wasn't an additional layer of indirection to consider. Essentially so I don't have to worry if the value is coming from the application, or the package manager, or my own configuration. However, I can see that since the defaults rely on the FHS and NixOS not being that way inclined, we might to reconsider this to be more opinionated. I am on the fence about this so would happily go with whichever is more conventionally desired in NixOS modules. I'm not sure what that is though :)
