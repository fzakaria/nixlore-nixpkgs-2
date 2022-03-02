From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mattermost: add secretFile option for declarative configs (again)
Date: Wed, 02 Mar 2022 13:23:20 +0000
Message-ID: <162479.rc817685533@nixpkgs.nixlore.dev>
In-Reply-To: <162479.patch.c29ca6704dfd@nixpkgs.nixlore.dev>
References: <162479@nixpkgs.nixlore.dev> <162479.patch.c29ca6704dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162479#discussion_r817685533
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -184,6 +184,25 @@ in
> [...]
> +
> +          Note that this merging will result in overwriting options which are
> +          set declaratively.
> +
> +          if <option>services.mattermost.mutableConfig"</option>
> +          is set to <literal>true</literal>, then this option has no effect.
> +        '';
> +      };

```suggestion
      environmentFile = mkOption {
        type = types.nullOr types.path;
        default = null;
        description = ''
          Environment file (see <literal>systemd.exec(5)</literal>
          "EnvironmentFile=" section for the syntax) to define variables for
          Mattermost. Environment variables will override settings in config.json. See 
          https://docs.mattermost.com/configure/configuration-settings.html#environment-variables for reference
        '';
      };
```
