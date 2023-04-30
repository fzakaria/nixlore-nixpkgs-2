From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sun, 30 Apr 2023 09:48:02 +0000
Message-ID: <160923.c1528983176@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1528983176
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight 
```
% systemd-run --user -t gio mime x-scheme-handler/https
Running as unit: run-u37615.service
Press ^] three times within 1s to disconnect TTY.
Default application for “x-scheme-handler/https”: userapp-Firefox-IN1NE1.desktop
Registered applications:
	userapp-Firefox-IN1NE1.desktop
	firefox.desktop
	chromium-browser.desktop
	google-chrome.desktop
Recommended applications:
	userapp-Firefox-IN1NE1.desktop
	firefox.desktop
	chromium-browser.desktop
	google-chrome.desktop
```
and a similar output for http/https.

It doesn't explain why Firefox isn't launched.
But at least it's clear where Chromium is coming from.

Adding `/run/current-system/sw` to PATH configuration doesn't seem to make a difference.
