From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foliate: add ebook reader module
Date: Tue, 28 Jun 2022 18:44:17 +0000
Message-ID: <179387.rc908825349@nixpkgs.nixlore.dev>
In-Reply-To: <179387.rc908216640@nixpkgs.nixlore.dev>
References: <179387@nixpkgs.nixlore.dev> <179387.rc908216640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179387#discussion_r908825349
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foliate.nix b/nixos/modules/programs/foliate.nix
> @@ -0,0 +1,117 @@
> +{ lib, pkgs, config, ... }:
> +
> +with lib; {
> +  options.programs.foliate = {
> +    enable = mkEnableOption "Foliate - A simple and modern eBook reader";
> +
> +    footer = {

I find value in using enumerations because they are discoverable and the possible values are known to be correct. Using freeform settings makes it easy to introduce wrong values (which can break the application), and using multiline strings makes it easy to introduce a syntax error or wrong values (which will avoid the settings or the application from working)

as you mentioned in the other comment, dconf is a special case. To me managing the options as enumerations seems safer. What we could do is having a `programs.foliate.extraConfig` option so that users can inject the values that are not exposed in this interface. What do you think?
