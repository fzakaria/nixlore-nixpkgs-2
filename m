From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assert that fish configuration is enabled if any user has fish as their shell
Date: Sat, 25 Mar 2023 13:51:19 +0000
Message-ID: <211603.c1483830546@nixpkgs.nixlore.dev>
In-Reply-To: <211603@nixpkgs.nixlore.dev>
References: <211603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211603#issuecomment-1483830546
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have quite a lot customizations of my `zsh` config for my user. It wouldn't make sense to have that at the system level. I fell like this could be a common usecase: Every user should be able to customize their shell.

I'm not asking you to disable the zsh customization for your user, I am asking to enable zsh system files rather than just having home-level files. They will provide defaults for others users (which does not exist in your case).

Every user can customize their shell with this option (this is what I am doing, I am also running a lot of customization at the home-level).

> If I do `sudo -E -u root -s` I have my normal user `zsh` shell as root. Just out of curiosity: What would happen, if I don't pass `users.users."gador".shell = pkgs.zsh;` and only use the home-manager config?

If you do this, then, your entry in `/etc/shadow` or `/etc/passwd` won't have the `zsh` shell configured, you will not have zsh as a default shell in some situations (maybe not all of them).
There's a lot of subtleties related to login shells, interactive shells, etc. when it comes to UNIX heritage.
