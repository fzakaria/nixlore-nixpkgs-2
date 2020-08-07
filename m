From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Fri, 07 Aug 2020 06:27:53 +0000
Message-ID: <93457.rc466846178@nixpkgs.nixlore.dev>
In-Reply-To: <93457.patch.fb6d63f3fdd9@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.patch.fb6d63f3fdd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r466846178
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor/profiles.nix b/nixos/modules/security/apparmor/profiles.nix
> @@ -0,0 +1,315 @@
> [...]
> +  '';
> +  "abstractions/kerberosclient" = ''
> +    include ${pkgs.apparmor-profiles}/etc/apparmor.d/abstractions/kerberosclient
> +    ${etcRule {path="krb5.keytab"; mode="rk";}}
> +    ${etcRule "krb5.conf"}
> +    ${etcRule "krb5.conf.d"}
> +    ${etcRule {path="krb5.conf.d"; trail="/*";}}
> +

I see CI is complaining that the four spaces on this blank line should be deleted.
