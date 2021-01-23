From: "DarthPJB" <DarthPJB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Per-user packages fail to install with altered user.name
Date: Sat, 23 Jan 2021 19:21:11 +0000
Message-ID: <107353.c766165402@nixpkgs.nixlore.dev>
In-Reply-To: <107353@nixpkgs.nixlore.dev>
References: <107353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107353#issuecomment-766165402
X-GitHub-Login: DarthPJB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love that @nixinator 

I've started figuring out the code in question, and it makes some sense to me:

```    environment.etc = (mapAttrs' (name: { packages, ... }: {
      name = "profiles/per-user/${name}";
      value.source = pkgs.buildEnv {
        name = "user-environment";
        paths = packages;
        inherit (config.environment) pathsToLink extraOutputsToInstall;
        inherit (config.system.path) ignoreCollisions postBuild;
      };
    }) (filterAttrs (_: u: u.packages != []) cfg.users)); 
```

This uses a list of users containing per-user packages, then appears to use the name within to generate the per-user path in the line i've been looking at. I've never used mapattrs', so i'm trying to understand the scope here somewhat.
