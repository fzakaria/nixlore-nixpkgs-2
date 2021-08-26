From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Thu, 26 Aug 2021 09:33:41 +0000
Message-ID: <130380.c906248586@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-906248586
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want to use the latest gnome-settings-daemon from GNOME, we would surely like to see issues for the components that are failing there

@tintou Thanks! The vanilla gnome-settings-daemon 3.38 works for us so far.

Just add a commit (ac9eec0e418ea557f951fc54556b34c4e52dc056) to test vanilla gnome-settings-daemon 40. I am not sure if mixing mutter 3.38 and g-s-d 40 is a good idea because while this doesn't work for me (see below screenshot), upgrading both mutter and g-s-d to 40 however works (only minor issues, see https://github.com/elementary/gala/pull/980#issuecomment-891089087). Maybe @davidak, would you like to try reproduce this? (This commit will be dropped on my next push, unless we figure out a solution)

- [Result of `nix-build pantheon.nix`](https://github.com/bobby285271/nixpkgs/blob/switchboard/nixos/tests/pantheon.nix) - https://gist.github.com/bobby285271/4307507689e9194665885cc645a8975f#file-pantheon-with-mutter338-gsd40-log-L807 I will try to find if there any useful info inside.

https://user-images.githubusercontent.com/20080233/130938413-b0eadeab-d74b-4424-9061-f55980e616e6.png
