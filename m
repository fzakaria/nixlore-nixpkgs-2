From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Thu, 25 Feb 2021 20:00:16 +0000
Message-ID: <101071.rc583126514@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.45e5d726b22d@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.45e5d726b22d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r583126514
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor/includes.nix b/nixos/modules/security/apparmor/includes.nix
> @@ -0,0 +1,301 @@
> +{ config, lib, pkgs, ... }:
> +let
> +  inherit (builtins) attrNames hasAttr isAttrs;
> +  inherit (lib) getLib;
> +  inherit (config.environment) etc;
> +  etcRule = arg:

I can read what this is doing but do you mind adding a comment here? You probably wrote this function as it is "abstracting" some complexity away from the code further down this file. Now I just have to grok what that complexity is.
