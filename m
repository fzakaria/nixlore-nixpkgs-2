From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tang: create module for tang server
Date: Mon, 07 Aug 2023 22:41:29 +0000
Message-ID: <247037.rc1286437366@nixpkgs.nixlore.dev>
In-Reply-To: <247037.patch.06a867061d71@nixpkgs.nixlore.dev>
References: <247037@nixpkgs.nixlore.dev> <247037.patch.06a867061d71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247037#discussion_r1286437366
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tang.nix b/nixos/modules/services/security/tang.nix
> @@ -0,0 +1,66 @@
> [...]
> +    environment.systemPackages = [ pkgs.tang ];
> +
> +    systemd.services."tangd@" = {
> +      description = "Tang server";
> +      path = [ pkgs.jose pkgs.tang ];
> +      preStart = ''
> +        if ! test -n "$(${pkgs.findutils}/bin/find /var/lib/tang -maxdepth 1 -name '*.jwk' -print -quit)"; then
> +          ${cfg.package}/libexec/tangd-keygen /var/lib/tang

```suggestion
        if ! test -n "$(${pkgs.findutils}/bin/find "$STATE_DIRECTORY" -maxdepth 1 -name '*.jwk' -print -quit)"; then
          ${cfg.package}/libexec/tangd-keygen "$STATE_DIRECTORY"
```
