From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Sat, 29 Aug 2020 16:08:33 +0000
Message-ID: <91121.rc479664067@nixpkgs.nixlore.dev>
In-Reply-To: <91121.rc475062012@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.rc475062012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r479664067
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -1,11 +1,309 @@
> [...]
> +  # Previously, all certs were owned by whatever user was configured in
> +  # config.security.acme.certs.<cert>.user. Now everything is owned by and
> +  # run by the acme user.
> +  userMigrationService = {
> +    description = "Fix owner and group of all ACME certificates";
> +
> +    script = with builtins; concatStringsSep "\n" (mapAttrsToList (cert: data: ''
> +      for fixpath in /var/lib/acme/'${cert}' /var/lib/acme/.lego/'${cert}'; do

Yes! that would be better :)
