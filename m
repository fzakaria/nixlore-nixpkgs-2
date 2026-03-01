From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There is no way to permanently enable accessibility options for GDM (large text, cursors size, etc)
Date: Sun, 01 Mar 2026 00:35:57 +0000
Message-ID: <137635.c3978719506@nixpkgs.nixlore.dev>
In-Reply-To: <137635@nixpkgs.nixlore.dev>
References: <137635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137635#issuecomment-3978719506
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now that dconf can be declaratively set, you can set a variety of values under the `org.gnome.desktop.a11y.applications` section for gdm like this for example

```
    programs.dconf.profiles.gdm.databases = [
      {
        settings = {
          "org/gnome/desktop/a11y/applications" = {
            screen-magnifier-enabled = true;
          };
        };
      }
    ];
```
