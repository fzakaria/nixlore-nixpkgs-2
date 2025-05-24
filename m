From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Sat, 24 May 2025 10:19:25 +0000
Message-ID: <259641.c2906752559@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2906752559
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I face an issue, Clicking on URL don't open default browser : I have
> 
> ```
> ~$ xdg-settings get default-web-browser
> librewolf.desktop
> ```
> 
> but when I click on a URL, written in an email in Thunderbird or in a message in Element, nothing happen.
> 
> I had a similar issue a year ago using Lily's flake : [lilyinstarlight/nixos-cosmic#273](https://github.com/lilyinstarlight/nixos-cosmic/issues/273) I tried the trick given at that time and after a reboot, it does work.
> 
> I don't know what she did but this trick wasn't necessary anymore using Lily's flake?

Do you all also have to add this to your configuration.nix file to solve this issue? : 
```
      systemd.user.extraConfig = ''DefaultEnvironment="PATH=/run/wrappers/bin:/etc/profiles/per-user/%u/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"'';
```
If yes, would it be possible as Lily did in her flake to make cosmic import env vars into systemd user environment like it's supposed to in order to be able to remove this line?
