From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add systemd chapter
Date: Fri, 17 Dec 2021 09:04:01 +0000
Message-ID: <142282.rc771215981@nixpkgs.nixlore.dev>
In-Reply-To: <142282.patch.7e0abb67d512@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev> <142282.patch.7e0abb67d512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282#discussion_r771215981
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/systemd-handling-dependencies.section.md b/nixos/doc/manual/development/systemd-handling-dependencies.section.md
> @@ -0,0 +1,26 @@
> [...]
> +- use `partOf = [ "B" ];`, if service A needs to re-started when service B is.
> +
> +Note that `wants,requires,bindsTo` are orthogonal to `after`. The most common occurence in nixpkgs is `requires` and `after`.
> +
> +### Examples {#sec-systemd-handling-dependencies-examples}
> +
> +- Web-app dependency on a database. If the web-app cannot start without the database, use `requires` and `after`. If you would rather have it operate even without a database use `wants` and `after`. [example in nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L169)
> +- Database migration and setup script for a web-app. It is common to make a service for database setup and migration. This service should be `partOf` the webapp service as everytime the webapp is restarted, this service should be restarted as well.

```suggestion
- Database migration and setup script for a web-app. It is common to make a service for database setup and migration. This service should be `partOf` the web-app service as every time the web-app restarts, this service should be restarted as well.
```
