From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Sat, 01 Oct 2022 10:44:27 +0000
Message-ID: <191231.rc985084069@nixpkgs.nixlore.dev>
In-Reply-To: <191231.rc982799031@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.rc982799031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r985084069
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/birdsitelive.nix b/nixos/modules/services/networking/birdsitelive.nix
> @@ -0,0 +1,442 @@
> [...]
> +                Type = mkOption {
> +                  type = types.str;
> +                  default = "postgres";
> +                  visible = false;
> +                  description = mdDoc "Database type.";
> +                };
> +
> +                Host = mkOption {

The enclosing `services.birdsitelive.settings` option uses `freeformType` even though the explicitly listed options within use more concrete types. I could make the latter freeform as well, but that would only permit users specifying an incorrect configuration.

I don’t know the conventions around freeform settings, but sticking to the configuration structure of the application and defining explicit options with defaults, documentation and examples for mandatory and common items felt like the most sensible way to me.
