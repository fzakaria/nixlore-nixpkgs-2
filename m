From: "prikhi" <prikhi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm-mini-greeter not starting none+bspwm session
Date: Tue, 12 Jan 2021 02:30:49 +0000
Message-ID: <108289.c758353109@nixpkgs.nixlore.dev>
In-Reply-To: <108289@nixpkgs.nixlore.dev>
References: <108289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108289#issuecomment-758353109
X-GitHub-Login: prikhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, at present, mini doesn't do any work w/ trying to find a session - it relies solely on the lightdm's default session functionality...
Eventually I'd like to add session management if the `user-session` is not set, but for now should I just add something like this to the nixos section of the README?
```nix
services.xserver.displayManager.lightdm.extraSeatDefaults = ''
  user-session = awesome
''
```
Should I remove the bit that mentions setting `windowManager.default = "awesome"`?
