From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Tue, 27 Jul 2021 03:07:37 +0000
Message-ID: <116578.rc677083721@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc610026155@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc610026155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r677083721
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +    port = mkOption {
> +      type = types.port;
> +      default = 1880;
> +      description = "Listening port.";
> +    };
> +
> +    userDir = mkOption {

`userDir` still isn't created if the user specifies anything other than the default, and `/var/lib/node-red` is created even if the user specifies something else. How about [this](https://github.com/NixOS/nixpkgs/commit/42219a0df086a580d96e54dbd65d6f081c6dc20a)?
