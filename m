From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Sun, 02 May 2021 17:32:47 +0000
Message-ID: <119638.rc624728773@nixpkgs.nixlore.dev>
In-Reply-To: <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r624728773
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -76,6 +77,17 @@ in {
>        default = "/var/lib/nextcloud";
>        description = "Storage path of nextcloud.";
>      };
> +    datadir = mkOption {
> +      type = types.str;
> +      default = null;

If you set it to `null` by default, you have to use `types.nullOr types.str` as `type`. Otherwise you'll get an error like this:

```
error: A definition for option `services.nextcloud.datadir' is not of type `string'. Definition values:
       - In `/home/ma27/Projects/nixpkgs/nixos/modules/services/web-apps/nextcloud.nix': null
(use '--show-trace' to show detailed location information)

```
