From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add webdav package and webdav service
Date: Mon, 08 Nov 2021 15:30:13 +0000
Message-ID: <145035.rc744836589@nixpkgs.nixlore.dev>
In-Reply-To: <145035.rc744721373@nixpkgs.nixlore.dev>
References: <145035@nixpkgs.nixlore.dev> <145035.rc744721373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145035#discussion_r744836589
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/webdav.nix b/nixos/modules/services/network-filesystems/webdav.nix
> @@ -0,0 +1,91 @@
> [...]
> +    services.webdav = {
> +      enable = mkEnableOption "WebDAV server";
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.webdav;
> +        description = "The WebDAV package to use.";
> +      };

I know nix overlay.  I am coming from the Guix world and a Guix service always provides an option to override package.  I'll remove this option if using overlay here is the standard nix way.
