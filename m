From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Tue, 04 Jul 2023 12:05:31 +0000
Message-ID: <198130.rc1251938491@nixpkgs.nixlore.dev>
In-Reply-To: <198130.patch.a920a83c0bca@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.patch.a920a83c0bca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1251938491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -761,28 +777,174 @@ in {
> [...]
> +          alias = "/var/lib/mastodon/public-system/";
> +          priority = 2290;
> +
> +          extraConfig = ''
> +            add_header Cache-Control 'public, max-age=2419200, immutable';
> +            ${nginxCommonHeaders}
> +          '';
> +        };

Those all seem to be duplicated except of the priority. I would say we move the common things in to a variable and merge the priority into that.

```
      let 
        commonLocation = {
          tryFiles = "$uri =404";
          extraConfig = ''
            add_header Cache-Control 'public, max-age=2419200, immutable';
            ${nginxCommonHeaders}
          '';
        };
      in
        locations."^~ /system/" = commonLocatuion / {
          alias = "/var/lib/mastodon/public-system/";
          priority = 2290;
        };
```
