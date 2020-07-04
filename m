From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/molly-brown: init
Date: Sat, 04 Jul 2020 23:05:44 +0000
Message-ID: <92220.rc449812434@nixpkgs.nixlore.dev>
In-Reply-To: <92220.patch.9687fcb8afb4@nixpkgs.nixlore.dev>
References: <92220@nixpkgs.nixlore.dev> <92220.patch.9687fcb8afb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92220#discussion_r449812434
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/molly-brown.nix b/nixos/modules/services/web-servers/molly-brown.nix
> @@ -0,0 +1,132 @@
> [...]
> +      type = types.path;
> +      default = homeDir + "/docbase";
> +      description = "Base directory for Gemini content.";
> +    };
> +
> +    logPath = mkOption {
> +      type = types.path;
> +      default = homeDir + "/molly.log";

Can we log to the system log instead? If not are logs automatically rotated? Maybe `/var/log/molly/` is a better convention if the system log isn't possible. Not overly important, though.
