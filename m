From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: add containers.<name>.overlayMounts
Date: Tue, 21 Mar 2023 00:55:02 +0000
Message-ID: <148715.rc1142805379@nixpkgs.nixlore.dev>
In-Reply-To: <148715.patch.460f8a5236b1@nixpkgs.nixlore.dev>
References: <148715@nixpkgs.nixlore.dev> <148715.patch.460f8a5236b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148715#discussion_r1142805379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -346,6 +378,13 @@ let
>  
>    mkBindFlags = bs: concatMapStrings mkBindFlag (lib.attrValues bs);
>  
> +  mkOverlayFlag = d:
> +               let flagPrefix = if d.isReadOnly then " --overlay-ro=" else " --overlay=";
> +                   mountstr = concatStringsSep ":" (d.hostPaths ++ [ d.mountPoint ]);
> +               in flagPrefix + mountstr ;

```suggestion
  mkOverlayFlag = d:
    let
      flagPrefix = if d.isReadOnly then " --overlay-ro=" else " --overlay=";
      mountstr = concatStringsSep ":" (d.hostPaths ++ [ d.mountPoint ]);
    in
      flagPrefix + mountstr;
```
