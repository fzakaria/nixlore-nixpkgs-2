From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anuko-time-tracker: init at 1.22.19.5806
Date: Fri, 07 Apr 2023 13:18:00 +0000
Message-ID: <214063.rc1160695501@nixpkgs.nixlore.dev>
In-Reply-To: <214063.rc1158965914@nixpkgs.nixlore.dev>
References: <214063@nixpkgs.nixlore.dev> <214063.rc1158965914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214063#discussion_r1160695501
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/anuko-time-tracker.nix b/nixos/modules/services/web-apps/anuko-time-tracker.nix
> @@ -0,0 +1,356 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    assertions = [
> +      {
> +        assertion = cfg.database.createLocally -> cfg.database.passwordFile == null;
> +        message = "services.anuko-time-tracker.database.passwordFile cannot be specified if services.anuko-time-tracker.database.createLocally is set to true.";

This is taken from https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/cloudlog.nix#L300
I think the reasoning is that if you let the nixos module create the database locally, you don't need to supply a password. Not sure what the reasoning behind that is either.
If you know a better (PHP based) web app example in nixpkgs that I should take inspiration from let me know!
