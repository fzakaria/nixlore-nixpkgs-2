From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adjusting screen brightness in the elementary greeter does not work
Date: Sun, 11 Oct 2020 03:37:26 +0000
Message-ID: <100119.c706644633@nixpkgs.nixlore.dev>
In-Reply-To: <100119@nixpkgs.nixlore.dev>
References: <100119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100119#issuecomment-706644633
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m not sure I understand how this can be related here, because I am talking about the greeter, where there is no user session yet. (My user has zsh configured as the shell indeed, but it is present in /etc/shells.)

I believe the greeter it still could be the same issue, because it will run with the shell of the `lightdm` user. And I can see in the `lightdm` module that no shell is set, so it's the default `shadow` which I don't think will be in `/etc/shells`. Do you think you could try setting `users.users.lightdm.shell = pkgs.bash;`?
