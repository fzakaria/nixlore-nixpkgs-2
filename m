From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wordpress: plugins and themes as attrs
Date: Sat, 14 Jan 2023 12:07:00 +0000
Message-ID: <210686.rc1070256745@nixpkgs.nixlore.dev>
In-Reply-To: <210686.rc1070255118@nixpkgs.nixlore.dev>
References: <210686@nixpkgs.nixlore.dev> <210686.rc1070255118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210686#discussion_r1070256745
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -106,62 +106,36 @@ let
> [...]
> -                # Installing simply means copying all files to the output directory
> -                installPhase = "mkdir -p $out; cp -R * $out/";
> -              };
> -            # And then pass this theme to the themes list like this:
> -            in [ embedPdfViewerPlugin ]
> +            with pkgs.wordpressPackages.plugins; {
> +              inherit embed-pdf-viewer-plugin;
> +            }

my thinking was that for users who are converting this:
```nix
with pkgs.wordpressPackages.plugins; [
  add-widget-after-content
  hkdev-maintenance-mode
  static-mail-sender-configurator
]
```
to the new format, that something like this:
```nix
with pkgs.wordpressPackages.plugins; {
  inherit add-widget-after-content;
  inherit hkdev-maintenance-mode;
  inherit static-mail-sender-configurator;
}
```
would read better than either this:
```nix
{
  inherit (pkgs.wordpressPackages.plugins) add-widget-after-content;
  inherit (pkgs.wordpressPackages.plugins) hkdev-maintenance-mode;
  inherit (pkgs.wordpressPackages.plugins) static-mail-sender-configurator;
}
```
or this:
```nix
{
  inherit (pkgs.wordpressPackages.plugins) add-widget-after-content hkdev-maintenance-mode static-mail-sender-configurator;
}
```
