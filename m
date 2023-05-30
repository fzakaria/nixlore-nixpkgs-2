From: "DavidOliver" <DavidOliver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: can't login after suspend/resume
Date: Tue, 30 May 2023 22:34:43 +0000
Message-ID: <99668.c1569217494@nixpkgs.nixlore.dev>
In-Reply-To: <99668@nixpkgs.nixlore.dev>
References: <99668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99668#issuecomment-1569217494
X-GitHub-Login: DavidOliver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New NixOS user here, with this issue on a couple of machines in 22.11 stable. @rapenne-s, I see you closed this issue in September - do you know if it's somehow solved/fixable?

Anyway, if I remember correctly, I read that at some stage Pantheon's own greeter was retired from use as it caused too many issues. However, the lock screen looks very Pantheon'esque, and the current documentation says that Pantheon's greeter is used by default.

I have logs for locking and trying to unlock from journalctl for both machines, in case that would be useful.

`/var/log/lightdm/seat0-greeter.log`:

> (io.elementary.greeter:3551): Handy-WARNING **: 22:33:02.894: Failed to load icon: Error opening file /home/david/.face: Permission denied
> 
> ** (io.elementary.greeter:3551): CRITICAL **: 22:33:02.919: MainWindow.vala:358: prompt: `Password: ' (1)
> 
> ** (io.elementary.greeter:3551): CRITICAL **: 22:33:03.132: MainWindow.vala:358: prompt: `Password: ' (1)


My `configuration.nix`:

```nix
  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the Pantheon Desktop Environment.
  services.xserver.desktopManager.pantheon.enable = true;
```

Mentions of a couple of people I've seen involved in this and other Pantheon issues: @worldofpeace , @davidak .

---

I've just found that I can use another greeter (gtk) to successfully log back in after either locking and suspending, so that's good.

```nix
  # Enable the Pantheon Desktop Environment.
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.displayManager.lightdm.greeters.pantheon.enable = false;
  services.xserver.displayManager.lightdm.greeters.gtk.enable = true;
  services.xserver.desktopManager.pantheon.enable = true;
```

---

And now I've found that on my desktop, shortly after resuming, both Firefox and the default web browser can't successfully load TLS/https webpages. That seems non-greeter related, and I'll try on my laptop and perhaps make a new issue.
