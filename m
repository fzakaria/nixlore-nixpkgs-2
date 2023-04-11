From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Tue, 11 Apr 2023 08:40:01 +0000
Message-ID: <225274.rc1162485807@nixpkgs.nixlore.dev>
In-Reply-To: <225274.rc1161959328@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.rc1161959328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1162485807
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
> @@ -0,0 +1,401 @@
> [...]
> +          It is otherwise recommended to configure required packages via
> +          {option}`extraPackages` with this option disabled.
> +
> +          [templates]: https://github.com/PufferPanel/templates
> +        '';
> +      };
> +
> +      dynamicLinker = lib.mkOption {

Actually, no, it’s possible to set FHS-compatible PufferPanel wrapper (i.e. `buildFHSUserEnv`) using `package` option. I’ll document that and remove `compat` block. Requires loosening `RestrictNamespaces` to allow `mnt` and `user` (mount and user namespaces), but that shouldn’t be an issue.
