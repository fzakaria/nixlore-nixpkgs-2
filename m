From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginx: support basic auth in location blocks
Date: Tue, 20 Oct 2020 23:22:18 +0000
Message-ID: <101192.rc508896668@nixpkgs.nixlore.dev>
In-Reply-To: <101192.rc508874657@nixpkgs.nixlore.dev>
References: <101192@nixpkgs.nixlore.dev> <101192.rc508874657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101192#discussion_r508896668
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/location-options.nix b/nixos/modules/services/web-servers/nginx/location-options.nix
> @@ -9,6 +9,31 @@ with lib;
> [...]
> +    };
> +
> +    basicAuthFile = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = ''
> +        Basic Auth password file for a vhost.
> +        Can be created via: <command>htpasswd -c &lt;filename&gt; &lt;username&gt;</command>

Right. I mean, in an ideal world I would like this to say "use `htpasswd -B` to create bcrypt hashed passwords", but nginx doesn't support those.

So maybe just something along the lines of: "Warning: The generate file contains the users' passwords in a non-cryptographically-securely hashed way"
