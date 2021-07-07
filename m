From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-flashback: backport gnome-flashback and panel fixes
Date: Wed, 07 Jul 2021 04:00:53 +0000
Message-ID: <128635.c875255858@nixpkgs.nixlore.dev>
In-Reply-To: <128635@nixpkgs.nixlore.dev>
References: <128635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128635#issuecomment-875255858
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used this branch to rebuild my system.  The relevant bit of my config looks like this:

```
      desktopManager.gnome = {
        enable = true;
        flashback.enableMetacity = true;
        flashback.customSessions = [{
          wmName = "exwm";
          wmLabel = "EXWM";
          wmCommand = "${exwmRunScript}";
        }];
      };
```
Logging in with EXWM works as expected (`exwmRunScript` does the dbus reporting).  But logging in with Metacity gives me a black screen with a mouse pointer that doesn't do anything.
