From: "znewman01" <znewman01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 21 Nov 2022 20:30:00 +0000
Message-ID: <201562.rc1028489209@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1028273601@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1028273601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1028489209
X-GitHub-Login: znewman01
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

> I'm not certain I understand the question, sorry!
>
> Do you mean "Why expose this option at all?".

Yeah, my comment was a little bit too brief I guess :)

> I wanted the entire configuration of osquery to be exposed to the user with as few module options as possible.
> [...]
> I've seen that in modules like the one for Prometheus, maintainers have painstakingly translated the Prometheus configuration file format into documented module options. I guess people find this to be a valuable addition but I would imagine it is also a lot of work to maintain that between versions. Instead, I've opted to provide the bare minimum options that expose the entire configuration to users.

Agreed that we don't need to tediously copy all configuration options. I think a nice way to split the difference is something like what you're doing here: allow first-class configuration for a small set of "important" options and add an `extraConfig` for everything else.

> I wanted the entire configuration of osquery to be exposed to the user with as few module options as possible.
> I felt that the simplest way of passing all of the flags is through the flagfile and the flags module option, simplifying our execStart to just osquery --flagfile /path/to/flagfile.
> I've included the flagfile module option so that users can control this location if they choose.

But if you're configuring osquery via NixOS, you shouldn't really have a need for a `flagfile` at all, right? NixOS may (under the hood) use the `flagfile` to enact your configuration, but it's not terribly idiomatic to do "runtime configuration" in this manner. So I think your `config` is a great idea, but why allow the run-time escape hatch at all? It's a little bit at-odds with the determinism/reproducibility goals.

> However, I can see that since the defaults rely on the FHS and NixOS not being that way inclined, we might to reconsider this to be more opinionated. 

Yeah, I think respecting application defaults *unless* they're broken on Nix is probably a good compromise.

---------------------------------------------------------

Hopefully that made a bit more sense—LMK if not.
