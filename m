From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] peertube: 4.3.1 -> 5.0.0
Date: Fri, 16 Dec 2022 21:32:07 +0000
Message-ID: <205955.rc1051179498@nixpkgs.nixlore.dev>
In-Reply-To: <205955.patch.37bea1a0893a@nixpkgs.nixlore.dev>
References: <205955@nixpkgs.nixlore.dev> <205955.patch.37bea1a0893a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205955#discussion_r1051179498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -282,6 +294,18 @@ in {
> [...]
> +      }
> +      { assertion = cfg.secrets.secretsFile == null || !lib.hasPrefix builtins.storeDir cfg.secrets.secretsFile;
> +          message = ''
> +            <option>services.peertube.secrets.secretsFile</option> points to
> +            a file in the Nix store. You should use a quoted absolute path to
> +            prevent this.
> +          '';
> +      }

We do not need or want to assert that. It is common knowledge that this is insecure.
