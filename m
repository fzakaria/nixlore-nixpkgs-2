From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: set service type to `notify`"
Date: Sat, 22 Jul 2023 15:43:58 +0000
Message-ID: <244843.rc1271311272@nixpkgs.nixlore.dev>
In-Reply-To: <244843.patch.44aee3459446@nixpkgs.nixlore.dev>
References: <244843@nixpkgs.nixlore.dev> <244843.patch.44aee3459446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244843#discussion_r1271311272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -577,7 +577,7 @@ in
>        '';
>  
>        serviceConfig = {
> -        Type = "notify";
> +        Type = "simple";

```suggestion
        Type = if (lib.versionAtLeast (lib.versions.majorMinor cfg.package.version) "1.20") then "notify" else "simple";
```

```
nix-repl> if (lib.versionAtLeast (lib.versions.majorMinor gitea.version) "1.20") then "notify" else "simple"
"notify"

nix-repl> if (lib.versionAtLeast (lib.versions.majorMinor forgejo.version) "1.20") then "notify" else "simple"
"simple"
```
