From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sun, 25 Apr 2021 08:30:56 +0000
Message-ID: <119719.rc619775110@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc619721188@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc619721188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r619775110
X-GitHub-Login: greizgh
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

I'm not aware of something other that `manage.py createsuperuser` to manage user creation, which only *creates* the user and does not update it (even less with a hashed password).
