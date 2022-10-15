From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/steam: Add fonts to /usr/share/fonts in the FHS
Date: Sat, 15 Oct 2022 08:33:04 +0000
Message-ID: <195521.rc996274496@nixpkgs.nixlore.dev>
In-Reply-To: <195521.rc996125417@nixpkgs.nixlore.dev>
References: <195521@nixpkgs.nixlore.dev> <195521.rc996125417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195521#discussion_r996274496
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -6,6 +6,14 @@ let
>    cfg = config.programs.steam;
>  
>    steam = pkgs.steam.override {
> +    extraPkgs = pkgs: [

Well you could do something like

```nix
lib.makeOverridable
  ( { extraPkgs, ... }@args:
    steam.override (args // { extraPkgs = pkgs: [...] ++ extraPkgs pkgs; }) )
  { extraPkgs = pkgs: []; }
```
(by the way, someone more experienced should check if that is the correct way to do it).

But its probably easier to edit `fhsenv.nix` instead..
