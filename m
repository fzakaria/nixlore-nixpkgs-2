From: "David-Kopczynski" <David-Kopczynski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: krisp module doesn't load
Date: Thu, 30 Jan 2025 00:16:57 +0000
Message-ID: <195512.c2623225299@nixpkgs.nixlore.dev>
In-Reply-To: <195512@nixpkgs.nixlore.dev>
References: <195512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195512#issuecomment-2623225299
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, Krisp seems to be broken when using WebCord out of the box (even though it is shown in the settings of Discord). However, this can be easily fixed by disabling `Use built-in Content Security Policy.` in the section `CONTENT SECURITY POLICY`. I am using the following snippet with home-manager:

Home-Manager configuration
```nix
{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [ webcord ];

  home-manager.users."user".xdg.configFile."WebCord/_config.json" = {

    # Copy config into place to prevent read-only errors when starting
    onChange =
      let
        dir = "${config.home-manager.users."user".xdg.configHome}/WebCord";
      in
      ''
        rm -f ${dir}/config.json
        cp ${dir}/_config.json ${dir}/config.json
        chmod u+w ${dir}/config.json
      '';

    text = builtins.toJSON {

      # General settings
      settings.advanced.redirection.warn = false;
      settings.general.menuBar.hide = true;
      settings.general.window.hideOnClose = false;

      # General permissions
      settings.privacy.permissions = {
        audio = true;
        display-capture = true;
        fullscreen = true;
        notifications = true;
        video = true;
      };

      # Disable CSP for better compatibility
      # (this also fixes Krisp)
      settings.advanced.csp.enabled = false;
    };
  };
}

```
