From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Mon, 25 Oct 2021 20:47:33 +0000
Message-ID: <124435.rc735955865@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc701223074@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc701223074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r735955865
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,194 @@
> [...]
> +          Restart = "on-failure";
> +          RestartSec = 10;
> +          StartLimitBurst = 5;
> +        };
> +      };
> +      services.nginx = mkIf cfg.nginx.enable {
> +        enable = mkDefault true;
> +        virtualHosts.${cfg.settings.global.server_name} = {

- Striking a good balance between simplicity and flexibility is *hard*.
- There will probably always be a moment where the user is expected to just fork it and do their own custom foo.
- Built-in configuration modules make more sense where tight integration between the server and the reverse proxy is required. A good example of this is the NextCloud module. I don't really see Conduit falling into this category though.
- I do think that putting a few example configurations for common setups into the documentation is the better solution to the problem. It also makes clear that one should hand-write that configuration from the beginning.
    - We could then talk about putting the generation of well-known entries back into `nixpkgs`, as it is common across all servers and maybe the most tedious/repetitive part of the whole endeavor.

However, I would not block merging some NGinx configuration option if it was of sufficiently high quality and suited for the most common use cases. At the moment it hard-codes some very strong opinions not matching the needs of most users.

- Most production setups have the server on a different domain
- The server's domain is rarely used exclusively, `deny all;` is not acceptable here
- The whole setup around `${upstream}` looks like a recipe for grievance, especially the part with splitting on colons
- The current `well-known` implementation looks buggy to me: the condition should be on the server domain and not on federation support.

This will require some time and work, so I re-suggest splitting this up into a secondary pull request. Given the above, merging "as is" is not an option to me anymore. Regarding TLS, Conduit seems to support a debug option to disable it. If this does not turn out to be viable, an NGinx reverse proxy will be required instead. You may copy over the existing options into the test, although much of it can be simplified due to the setup (e.g. you shouldn't need a `well-known`), so maybe writing that from scratch will be easier.
