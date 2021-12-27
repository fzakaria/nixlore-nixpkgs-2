From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mousai: Missing icons
Date: Mon, 27 Dec 2021 14:52:15 +0000
Message-ID: <150516.c1001603539@nixpkgs.nixlore.dev>
In-Reply-To: <150516@nixpkgs.nixlore.dev>
References: <150516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150516#issuecomment-1001603539
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still no luck. Added this to my system configuration:
```
environment.systemPackages = with pkgs; [
    gnome3.adwaita-icon-theme
    gnome.adwaita-icon-theme
    hicolor-icon-theme
    gtk3
    gtk4
  ];

xdg.icons.enable = true; 

home-manager.users.onny = {
    gtk = {
      enable = true;
      iconTheme = {
        name = "Adwaita-dark";
        package = pkgs.gnome3.adwaita-icon-theme;
      };
      theme = {
        name = "Adwaita-dark";
        package = pkgs.gnome3.gnome_themes_standard;
      };
      gtk4.extraConfig = {
        gtk-application-prefer-dark-theme = true;
      };
    };
}
```
Icons still missing in Mousai:

![20211227_15h48m37s_grim](https://user-images.githubusercontent.com/757752/147482751-0997d0b6-249f-467b-bbf6-3bdbebc97b29.png)

![20211227_15h48m28s_grim](https://user-images.githubusercontent.com/757752/147482755-c98a121a-cda1-4d7f-a11b-ac41b5749de0.png)

@bobby285271 On which desktop environment are you running the application?
