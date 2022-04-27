From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Wed, 27 Apr 2022 14:18:56 +0000
Message-ID: <167249.rc859858529@nixpkgs.nixlore.dev>
In-Reply-To: <167249.patch.6faf0f3b6598@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.patch.6faf0f3b6598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r859858529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/whoogle-search.nix b/nixos/modules/services/networking/whoogle-search.nix
> @@ -0,0 +1,127 @@
> [...]
> +    systemd.services.whoogle-search = {
> +      description = "Whoogle Search";
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ whoogle-search ];
> +
> +      preStart = ''
> +        mkdir -m 0750 -p ${cfg.dataDir}
> +        cp -r ${whoogle-search}/lib/python3.9/site-packages/app/static ${cfg.dataDir}/

```suggestion
        cp -r ${whoogle-search}/${python3.sitePackages}/app/static ${cfg.dataDir}/
```
