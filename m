From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Xray package, mostly a copy of v2ray, but with better UDP support
Date: Sat, 22 Oct 2022 14:25:06 +0000
Message-ID: <197072.rc1002494413@nixpkgs.nixlore.dev>
In-Reply-To: <197072.r1152003228@nixpkgs.nixlore.dev>
References: <197072@nixpkgs.nixlore.dev> <197072.r1152003228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197072#discussion_r1002494413
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +  in mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = (cfg.configFile == null) != (cfg.config == null);
> +        message = "Either but not both `configFile` and `config` should be specified for xray.";
> +      }
> +    ];

No longer required, see above comments.
