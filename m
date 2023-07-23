From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayfire-plugins-extra: init at 0.7.5; wayfire: refactor
Date: Sun, 23 Jul 2023 14:51:52 +0000
Message-ID: <236041.rc1271463966@nixpkgs.nixlore.dev>
In-Reply-To: <236041.patch.bf9d4a19bbf6@nixpkgs.nixlore.dev>
References: <236041@nixpkgs.nixlore.dev> <236041.patch.bf9d4a19bbf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236041#discussion_r1271463966
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/plugins.nix b/pkgs/applications/window-managers/wayfire/plugins.nix
> @@ -1,12 +1,13 @@
> [...]
> +    {
> +      wcm = callPackage ./wcm.nix { };
> +      wf-shell = callPackage ./wf-shell.nix { };
> +      wayfire-plugins-extra = callPackage ./wayfire-plugins-extra.nix { };
> +    };
>  in
> -self
> +lib.makeScope pkgs.newScope packages

Let's untangle the let stack:

```suggestion
lib.makeScope pkgs.newScope (self:
  let
    inherit (self) callPackage;
  in {
    wayfire-plugins-extra = callPackage ./wayfire-plugins-extra.nix { };
    wcm = callPackage ./wcm.nix { };
    wf-shell = callPackage ./wf-shell.nix { };
  };
)
```
