From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sun, 01 Jan 2023 01:30:24 +0000
Message-ID: <158486.rc1059694764@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r1059694764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
> @@ -3,32 +3,94 @@
> [...]
> +    programs.singularity.packageOverriden = (cfg.package.override (
> +      optionalAttrs cfg.enableFakeroot
> +        {
> +          newuidmapPath = "/run/wrappers/bin/newuidmap";
> +          newgidmapPath = "/run/wrappers/bin/newgidmap";
> +        }
> +      // optionalAttrs cfg.enableSuid
> +        {

```suggestion
      optionalAttrs cfg.enableFakeroot {
        newuidmapPath = "/run/wrappers/bin/newuidmap";
        newgidmapPath = "/run/wrappers/bin/newgidmap";
     } // optionalAttrs cfg.enableSuid {
```
