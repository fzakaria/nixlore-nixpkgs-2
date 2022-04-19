From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Tue, 19 Apr 2022 23:01:45 +0000
Message-ID: <158486.rc853558100@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r853558100
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
> @@ -3,32 +3,66 @@
> [...]
> +    environment.systemPackages = [ cfg.packageOverriden ];
> +    security.wrappers."${cfg.package.projectName}-suid" =
> +      {
> +        setuid = true;
>          owner = "root";
>          group = "root";
> -        source = "${singularity}/libexec/singularity/bin/starter-suid.orig";
> +        source = "${cfg.package}/libexec/${cfg.package.projectName}/bin/starter-suid.orig";

```diff
- source = "${cfg.package}/libexec/${cfg.package.projectName}/bin/starter-suid.orig";
+ source = "${cfg.packageOverriden}/libexec/${cfg.package.projectName}/bin/starter-suid.orig";
```
