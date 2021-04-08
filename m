From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Thu, 08 Apr 2021 19:50:08 +0000
Message-ID: <116578.rc610047776@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc610026155@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc610026155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r610047776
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

Most NixOS services don't use `DynamicUser`.

If you use `DynamicUser` then your service can only write data to `/var/{cache,lib,log}/*`, depending on the values you have passed to `StateDirectory` and friends.

If the sysadmin passed a different value the folder probably wouldn't exist, and even if it did, the service wouldn't have permission to write to it.
