From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutter: Enabling rt-scheduler fails
Date: Thu, 09 Mar 2023 05:00:34 +0000
Message-ID: <219926.c1461281448@nixpkgs.nixlore.dev>
In-Reply-To: <219926@nixpkgs.nixlore.dev>
References: <219926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219926#issuecomment-1461281448
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@L911P I've added this to my flake.nix

```
+                  services.xserver.desktopManager.gnome.extraGSettingsOverridePackages = [ pkgs.gnome.mutter ];
+                  services.xserver.desktopManager.gnome.extraGSettingsOverrides = ''
+                                                       [org.gnome.mutter]
+                                                       experimental-features=['rt-scheduler']
+                                               '';
 ```

and it looks like its working
![image](https://user-images.githubusercontent.com/12160/223923640-6b9989cd-e06c-4aca-a78d-9d4e35e9fb27.png)

you can have a look my base configuration 
https://github.com/kirillrdy/dotfiles/blob/master/flake.nix

maybe this will help you to investigate this further
