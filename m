From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns-admin: fix and add module
Date: Sat, 04 Dec 2021 22:00:29 +0000
Message-ID: <147714.rc762470822@nixpkgs.nixlore.dev>
In-Reply-To: <147714.patch.368b22d09b15@nixpkgs.nixlore.dev>
References: <147714@nixpkgs.nixlore.dev> <147714.patch.368b22d09b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147714#discussion_r762470822
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/powerdns-admin.nix b/nixos/modules/services/web-apps/powerdns-admin.nix
> @@ -0,0 +1,147 @@
> [...]
> +let
> +  cfg = config.services.powerdns-admin;
> +
> +  configText = ''
> +    ${cfg.config}
> +  ''
> +  + optionalString (cfg.secretKeyFile != null) ''
> +    with open('${cfg.secretKeyFile}') as file:

```suggestion
    with open('${cfg.secretKeyFile}', 'r') as file:
```
<del>The service cannot and should not be able to write to the file (same for `saltFile`).</del> Ignore this, it was an unrelated issue and it defaults to 'r'.
