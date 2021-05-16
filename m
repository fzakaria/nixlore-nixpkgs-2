From: "kamidon" <kamidon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't update settings after Gnome 40 update
Date: Sun, 16 May 2021 20:37:46 +0000
Message-ID: <123265.c841874207@nixpkgs.nixlore.dev>
In-Reply-To: <123265@nixpkgs.nixlore.dev>
References: <123265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123265#issuecomment-841874207
X-GitHub-Login: kamidon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, thank you for the quick reply.

> Also, before that, I would try running `systemctl status --user dconf`.

Before making any changes:
```
[amidon@kea-laptop:~]$ systemctl status --user dconf
Unit dconf.service could not be found.
```
 
After adding `systemd.packages = [ pkgs.dconf ];` to `configuration.nix`:
```
[amidon@kea-laptop:~]$ systemctl status --user dconf
● dconf.service - User preferences database
     Loaded: loaded (/nix/store/lgv4q1fv0694xlg59niwas1dd90b2j2w-dconf-0.40.0/s>
     Active: inactive (dead)
       Docs: man:dconf-service(1)

[amidon@kea-laptop:~]$ dconf write /org/gnome/shell/enabled-extensions "['drive-menu@gnome-shell-extensions.gcampax.github.com', 'audio-input-switcher@anduchs', 'audio-output-switcher@anduchs', 'alternate-tab@gnome-shell-extensions.gcampax.github.com', 'sound-output-device-chooser@kgshank.net', 'windowsNavigator@gnome-shell-extensions.gcampax.github.com', 'user-theme@gnome-shell-extensions.gcampax.github.com', 'paperwm@hedning:matrix.org']"

[amidon@kea-laptop:~]$ 
```

So, that appears to have resolved the problem. I checked and i don't have anything touching `systemd.packages` in my `configuration.nix` or the overlay referred to from it where I maintain some local configuration modifications, I don't think there is something specific to my configuration that tripped this up.

I'm very happy to have the overview working as it was very hard not to trigger it by habit. :-)  I'd be happy to do anything else that can help narrow down why this was a problem in the first place.
