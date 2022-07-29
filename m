From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Fri, 29 Jul 2022 16:38:32 +0000
Message-ID: <183717.rc933445207@nixpkgs.nixlore.dev>
In-Reply-To: <183717.patch.f23a1e6a54bb@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.patch.f23a1e6a54bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933445207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/mysql.nix b/nixos/modules/config/mysql.nix
> @@ -0,0 +1,485 @@
> [...]
> +    # libnss-mysql-root.cfg because it is changed to root after the
> +    # password is appended.
> +    system.activationScripts.mysql-auth-passwords = ''
> +      if [[ -r ${cfg.passwordFile} ]]; then
> +        umask 0077
> +
> +        conf_nss="$(mktemp)"
> +        cat /etc/libnss-mysql-root.cfg > $conf_nss

```suggestion
        cp /etc/libnss-mysql-root.cfg $conf_nss
```
