From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Tue, 15 Jun 2021 00:35:20 +0000
Message-ID: <126531.rc651364962@nixpkgs.nixlore.dev>
In-Reply-To: <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r651364962
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -0,0 +1,235 @@
> [...]
> +        group = "vikunja";
> +        isSystemUser = true;
> +      };
> +    };
> +
> +    users.groups.vikunja = {};
> +
> +    environment.etc."vikunja/config.json".source = configFile;

After reading upstream documentation it makes perfect sense that you did this. I will mention that there is a small "issue" we need to account for here: whenever the user changes `/etc/vikunja/config.json` (via NixOS options) the `systemd` service won't be restarted and changes won't take effect!

You need to make sure your `systemd` service has a hard dependency on the `configFile` so it will restart every time configuration is changed:

```
systemd.services.vikunja.restartTriggers = [ configFile ];
```
