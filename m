From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Fri, 17 Mar 2023 01:49:34 +0000
Message-ID: <218020.rc1139552790@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1131773887@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1131773887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1139552790
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -454,6 +471,38 @@ in
> [...]
> +          extraConfig = ''
> +            default_type "image";
> +          '' + nginxCommonHeaders;
> +        };
> +
> +        locations."^~ ${cfg.settings.server.STATIC_URL_PREFIX}/assets/" = {
> +          alias = "${cfg.package.data}/public/";
> +          tryFiles = "$uri =404";

If Gravatar is enabled, then `/avatar/<email-hash>?size=96` redirects (http/303) to `https://secure.gravatar.com/avatar/<email-hash>?d=identicon&s=96`

You are, however, correct, that the _local_ storage does not resize the images server-side (yet?[^1])
[^1]: Could change in the future, see https://github.com/go-gitea/gitea/issues/20918

Your avatar-serving breaks if
- Gravatar isn't disabled ([`DISABLE_GRAVATAR`](https://docs.gitea.io/en-us/config-cheat-sheet/#picture-picture)), which as of v1.18 moved to the database, meaning you can no longer `assert` it from the nixos config. **OR**
- `OFFLINE_MODE` is enabled, which also disables Gravatar as side effect. **OR**
- `AVATAR_STORAGE_TYPE`/`REPOSITORY_AVATAR_STORAGE_TYPE` is to something custom/not _local_

Plus, the docs for [`STATIC_URL_PREFIX`](https://docs.gitea.io/en-us/config-cheat-sheet/#server-server) explicitly state
> [...] Avatar images are dynamic resources and still served by Gitea. [...]
