From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Thu, 14 Jan 2021 12:53:20 +0000
Message-ID: <105739.rc557373310@nixpkgs.nixlore.dev>
In-Reply-To: <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r557373310
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -85,10 +96,16 @@ in
>          StateDirectory = "nomad";
>          TasksMax = "infinity";
>          User = optionalString cfg.dropPrivileges "nomad";
> +      } // (if !cfg.enableDocker then { } else {

I think you can use `lib.optionalAttrs` here:

```nix
lib.optionalAttrs cfg.enableDocker { SupplementaryGroups = "docker"; }
```
