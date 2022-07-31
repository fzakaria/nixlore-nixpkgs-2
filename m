From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sun, 31 Jul 2022 10:24:21 +0000
Message-ID: <183717.rc933963198@nixpkgs.nixlore.dev>
In-Reply-To: <183717.patch.f23a1e6a54bb@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.patch.f23a1e6a54bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933963198
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/mysql.nix b/nixos/modules/config/mysql.nix
> @@ -0,0 +1,471 @@
> [...]
> +                disconnects every time the PAM operation has finished. This option may
> +                be useful in case the session lasts quite long.
> +              '';
> +            };
> +            logging = mkOption {
> +              description = "Options for logging authentication attempts in the MySQL database.";
> +              default = {};
> +              type = types.submodule {

it should be sufficient to set

``` nix
{
  logging = {
    enable = mkOption {};
    /* mkOption ... */
  };
}
```
