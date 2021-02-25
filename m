From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Thu, 25 Feb 2021 20:05:01 +0000
Message-ID: <101071.rc583129341@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.05d334cfe265@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.05d334cfe265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r583129341
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor/profiles.nix b/nixos/modules/security/apparmor/profiles.nix
> @@ -0,0 +1,11 @@
> +{ config, lib, pkgs, ... }:
> +let apparmor = config.security.apparmor; in
> +{
> +config.security.apparmor.packages = [ pkgs.apparmor-profiles ];
> +config.security.apparmor.policies."bin.ping".profile = lib.mkIf apparmor.policies."bin.ping".enable ''
> +  include "${pkgs.iputils.apparmor}/bin.ping"

Does this work with our ping that lives in `/run/wrappers`?
