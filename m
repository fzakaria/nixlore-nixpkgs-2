From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/spacecookie: convert into settings-style service module
Date: Mon, 29 Mar 2021 16:45:37 +0000
Message-ID: <107766.rc603450860@nixpkgs.nixlore.dev>
In-Reply-To: <107766.rc602952635@nixpkgs.nixlore.dev>
References: <107766@nixpkgs.nixlore.dev> <107766.rc602952635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107766#discussion_r603450860
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
> @@ -4,43 +4,182 @@ with lib;
> [...]
> +              Files in there need to be world-readable since
> +              the spacecookie service file sets
> +              <literal>DynamicUser=true</literal>.
> +            '';
> +          };
> +
> +          options.log = mkOption {
> +            type = types.submodule {

You're right, thanks! The generated config file is a bit noisier now, but shouldn't really matter.
