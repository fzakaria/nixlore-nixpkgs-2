From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Thu, 29 Apr 2021 23:01:35 +0000
Message-ID: <119719.rc623455919@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc619721188@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc619721188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r623455919
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,276 @@
> [...]
> +    };
> +
> +    initialAdminPassword = mkOption {
> +      example = "someStrongPass";
> +      type = types.str;
> +      description = ''
> +        Seafile Seahub Admin Account initial password.
> +        Should be change via Seahub web front-end.

Yes, I actually had planned to always execute a custom SQL statement at each preExec, always replacing the password hash with the configured one.
As some other NixOS modules are taking your approach of initial password setting as well, it is not wrong what you're doing. I am okay with both variants, but would've preferred the one that always stays in sync with the admin user state myself.
