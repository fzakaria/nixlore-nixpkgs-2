From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Sat, 27 Feb 2021 15:30:55 +0000
Message-ID: <101071.rc584141773@nixpkgs.nixlore.dev>
In-Reply-To: <101071.rc583129341@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.rc583129341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r584141773
X-GitHub-Login: ju1m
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

Yes, but the relevant code is where `ping`'s wrappers are added, in `nixos/modules/tasks/network-interfaces.nix`: https://github.com/NixOS/nixpkgs/pull/101071/files#diff-0880fae3bbdeb321ece213e5fdb68064fc7eade20cdcfd27b14268e811e36d77
