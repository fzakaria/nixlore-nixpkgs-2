From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Fri, 03 Mar 2023 12:47:46 +0000
Message-ID: <180469.rc1124409207@nixpkgs.nixlore.dev>
In-Reply-To: <180469.rc1124350817@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.rc1124350817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1124409207
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/authelia.nix b/nixos/modules/services/web-servers/authelia.nix
> @@ -0,0 +1,181 @@
> [...]
> +        type = types.str;
> +      };
> +      group = mkOption {
> +        default = "authelia-${name}";
> +        type = types.str;
> +      };
> +
> +      jwtSecretFile = mkOption {

I think a general environment option is good but I think a secrets section is still useful to promote setting them properly.
I'll maybe put these under `secrets.X` and have a separate environment and then merge the results
