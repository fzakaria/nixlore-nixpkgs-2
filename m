From: "LongerHV" <LongerHV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Fri, 03 Mar 2023 11:50:06 +0000
Message-ID: <180469.rc1124350817@nixpkgs.nixlore.dev>
In-Reply-To: <180469.patch.f1a2adbcbb53@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.patch.f1a2adbcbb53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1124350817
X-GitHub-Login: LongerHV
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

I think a generic `environment` option would be better than defining all possible secret files this way.
