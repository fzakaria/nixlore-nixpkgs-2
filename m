From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add option to remove gnome-panel, auto-generate wmName
Date: Fri, 28 May 2021 09:44:16 +0000
Message-ID: <113957.rc641418235@nixpkgs.nixlore.dev>
In-Reply-To: <113957.rc641336601@nixpkgs.nixlore.dev>
References: <113957@nixpkgs.nixlore.dev> <113957.rc641336601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113957#discussion_r641418235
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -216,20 +216,26 @@ in
> [...]
> +          example = "false";
> +          description = "Whether to enable the standard Metacity GNOME flashback session.";
> +        };
>  
>          customSessions = mkOption {
>            type = types.listOf (types.submodule {
>              options = {
> +              # Deprecated, kept here just to show an error later.

I get:
```
The option `services.xserver.desktopManager.gnome.flashback.customSessions.*.assertions' does not exist. Definition values:
- In `/etc/nixos/nixpkgs/nixos/modules/services/x11/desktop-managers/gnome.nix':
    [
      {
        assertion = true;
        message = ''
          The option definition `wmName' in  no longer has any effect; please remove it.
    ...
```
