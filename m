From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sun, 31 Jul 2022 10:27:29 +0000
Message-ID: <183717.rc933963638@nixpkgs.nixlore.dev>
In-Reply-To: <183717.patch.f23a1e6a54bb@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.patch.f23a1e6a54bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933963638
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/mysql.nix b/nixos/modules/config/mysql.nix
> @@ -0,0 +1,471 @@
> [...]
> +
> +    # Activation script to append the password from the password file
> +    # to the configuration files. It also fixes the owner of the
> +    # libnss-mysql-root.cfg because it is changed to root after the
> +    # password is appended.
> +    system.activationScripts.mysql-auth-passwords = ''
> +      if [[ -r ${cfg.passwordFile} ]]; then
> +        umask 0077

Doesn't this mean the umask is altered for any subsequent activation scripts? I think you should either reset the umask or do everything in here in a subshell.
