From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: refactor database.createLocally
Date: Fri, 05 May 2023 20:51:08 +0000
Message-ID: <229159.rc1186491541@nixpkgs.nixlore.dev>
In-Reply-To: <229159.patch.fddf531c6fa3@nixpkgs.nixlore.dev>
References: <229159@nixpkgs.nixlore.dev> <229159.patch.fddf531c6fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229159#discussion_r1186491541
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -198,6 +198,11 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The [services.wordpress.sites.&lt;name&gt;.plugins](#opt-services.wordpress.sites._name_.plugins) and [services.wordpress.sites.&lt;name&gt;.themes](#opt-services.wordpress.sites._name_.themes) options have been converted from sets to attribute sets to allow for consumers to specify explicit install paths via attribute name.
>  
> +- [`services.nextcloud.database.createLocally`](#opt-services.nextcloud.database.createLocally) now uses socket authentication and is no longer compatible with password authentication.
> +  - If you want the module to manage the database for you, unset [`services.nextcloud.config.dbpassFile`](#opt-services.nextcloud.config.dbpassFile) (and [`services.nextcloud.config.dbhost`](#opt-services.nextcloud.config.dbhost), if it's set).
> +  - If your database is external, simply set [`services.nextcloud.database.createLocally`](#opt-services.nextcloud.database.createLocally) to `false`.

Effectively this now adds a `postgresql` (or `mysql`) to the system closure if you have the following config:

```nix
{
  services.nextcloud = {
    enable = true;
    config.dbhost = "example.com";
  };
}
```

even though I clearly specified in my config that I have an external database. Additionally, the only source where this is clearly documented is the changelog of 23.05 (the `nextcloud.md` doesn't explicitly cover the case of an external host as database) and I don't expect anyone to read release-notes from the past.

I think this is highly counter-intuitive and I'd like to see this reverted (this won't make a difference for folks on stable or mysql who have declared `createLocally = true;` explicitly in the past).
