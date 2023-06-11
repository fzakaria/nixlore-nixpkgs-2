From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sun, 11 Jun 2023 06:03:55 +0000
Message-ID: <160923.c1586032163@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1586032163
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight 

> If not, you may need to make sure XDG_DATA_DIRS+PATH is correctly imported/set for systemd user scope

What's the correct way to do this?

I'm seeing this behavior:

```
$ nix shell pkgs#glib -c systemd-run --user -t gio mime x-scheme-handler/http
Running as unit: run-u30.service
Press ^] three times within 1s to disconnect TTY.
No default applications for “x-scheme-handler/http”

$ nix shell pkgs#glib -c gio mime x-scheme-handler/http
Default application for “x-scheme-handler/http”: firefox.desktop
Registered applications:
	firefox.desktop
Recommended applications:
	firefox.desktop
```
