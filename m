From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filebeat service
Date: Wed, 03 Nov 2021 17:02:11 +0000
Message-ID: <144122.rc742153877@nixpkgs.nixlore.dev>
In-Reply-To: <144122.patch.0fde100020e6@nixpkgs.nixlore.dev>
References: <144122@nixpkgs.nixlore.dev> <144122.patch.0fde100020e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144122#discussion_r742153877
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/filebeat.nix b/nixos/modules/services/logging/filebeat.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +      stateDir = mkOption {
> +        type = types.str;
> +        default = "/var/lib/filebeat";
> +        description = "The state directory. filebeat's own logs and other data are stored here.";
> +      };
> +
> +      extraConfig = mkOption {

This could be RFC42-style `settings`, like those in `metricbeat`. Those aren't plain and simple `settings` btw, but an improved mapping to avoid lists, because lists are not overridable and unnecessarily(?) ordered.
