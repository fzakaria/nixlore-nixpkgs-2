From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] peertube: 4.3.1 -> 5.0.0
Date: Fri, 16 Dec 2022 21:31:45 +0000
Message-ID: <205955.rc1051179303@nixpkgs.nixlore.dev>
In-Reply-To: <205955.patch.37bea1a0893a@nixpkgs.nixlore.dev>
References: <205955@nixpkgs.nixlore.dev> <205955.patch.37bea1a0893a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205955#discussion_r1051179303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -282,6 +294,18 @@ in {
>              prevent this.
>            '';
>        }
> +      { assertion = cfg.secrets.secretsFile != null;
> +          message = ''
> +            <option>services.peertube.secrets.secretsFile</option> needs to be set.
> +          '';
> +      }

Maybe just don't set any default for the setting
