From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pounce: init module
Date: Sat, 12 Mar 2022 16:52:39 +0000
Message-ID: <163862.rc825324328@nixpkgs.nixlore.dev>
In-Reply-To: <163862.patch.73f40c4a81fe@nixpkgs.nixlore.dev>
References: <163862@nixpkgs.nixlore.dev> <163862.patch.73f40c4a81fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163862#discussion_r825324328
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pounce.nix b/nixos/modules/services/networking/pounce.nix
> @@ -0,0 +1,224 @@
> [...]
> +    };
> +
> +    users.users = optionalAttrs (cfg.user == defaultUser) {
> +      ${defaultUser} =
> +        { description = "Pounce server daemon owner";
> +          group = cfg.group;
> +          home = cfg.dataDir;
> +          isNormalUser = true;

```suggestion
          isSystemUser = true;
```
daemon users are almost always system users. it might even be possible to run the bouncer using the `DynamicUser` systemd directives, that would remove the need for a dedicated user+group entirely.
