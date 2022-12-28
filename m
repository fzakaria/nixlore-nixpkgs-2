From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Wed, 28 Dec 2022 00:45:47 +0000
Message-ID: <197613.rc1057995717@nixpkgs.nixlore.dev>
In-Reply-To: <197613.rc1057923132@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.rc1057923132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1057995717
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/coder.nix b/nixos/modules/services/web-apps/coder.nix
> @@ -0,0 +1,172 @@
> [...]
> +        Restart = "on-failure";
> +        ExecStart = "${cfg.package}/bin/coder server";
> +        User = cfg.user;
> +        Group = cfg.group;
> +      };
> +    };
> +
> +    services.postgresql = {

@SuperSandro2000 it is great if module authors want to add this, but personally I don't consider it a requisite to merge. If someone wants the functionality later they can add it...

That being said, @shyim is a superstar so they probably are willing to add the functionality. Something like this:

```
options.coder.database = {
  name = mkOption {
    type = types.str;
    default = "coder";
    description = ...;
  };

  host = mkOption {
    type = types.str;
    default = "localhost";
    description = ...;
  };

  user = mkOption {
    type = types.str;
    default = "coder";
    description = ...;
  };

  createLocally = mkOption {
    type = types.bool;
    default = true;
    description = ... whether to create the database and database user locally ...
  };
};

config.assertions = [ { assertion = cfg.database.createLocally -> cfg.database.host = "localhost"; message = ...; } ];
```

@shyim - take a look at [search.nixos.org/options](https://search.nixos.org/options?channel=22.11&show=services.redmine.database.createLocally&from=0&size=50&sort=relevance&type=packages&query=createLocally) for a large number of examples.
