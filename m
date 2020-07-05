From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/molly-brown: init
Date: Sun, 05 Jul 2020 00:50:46 +0000
Message-ID: <92220.rc449818125@nixpkgs.nixlore.dev>
In-Reply-To: <92220.patch.9687fcb8afb4@nixpkgs.nixlore.dev>
References: <92220@nixpkgs.nixlore.dev> <92220.patch.9687fcb8afb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92220#discussion_r449818125
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/molly-brown.nix b/nixos/modules/services/web-servers/molly-brown.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +    logPath = mkOption {
> +      type = types.path;
> +      default = homeDir + "/molly.log";
> +      description = "Path of molly-brown log file.";
> +    };
> +
> +    extraConfig = mkOption {

You might consider a `settings` option here instead. Something along these lines:
```
settings = mkOption {
  type = with types; attrsOf (oneOf [ bool int str ]);
  default = {};
};
```
Then you can generate your config file from that and allow a nice structured configuration. This would be in addition to the existing options you have provided.
