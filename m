From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `keyd` only remaps laptop keyboard
Date: Tue, 16 May 2023 15:18:44 +0000
Message-ID: <226346.c1549879480@nixpkgs.nixlore.dev>
In-Reply-To: <226346@nixpkgs.nixlore.dev>
References: <226346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226346#issuecomment-1549879480
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@waot Check it out https://github.com/rvaiya/keyd#application-specific-remapping-experimental. As you can see, you need to write these settings in the `.config` folder, not `/etc/keyd/default.conf` as my service does, so these are user settings and not global on the computer. I only realized it now. Currently, my keyd service does not support this configuration. I know it is possible to declaratively create files in the user's home directory with `home-manager`, but not sure about `nixos` directly. Maybe it could be another service inside `home-manager` or I need to find a way to write files to the `config` folder without home-manager.

As a "temporary" workaround, if you use `home-manager`, you can set the configuration file `~/.config/keyd/app.conf` to be writable using the `xdg.configFile` command (https://mipmip.github.io/home-manager-option-search/) and run `keyd-application-mapper` at startup (read keyd manual section about exact steps). If you don't use `home-manager`, you can create a configuration file manually as you would on any other OS.

P.S. If you have any more questions, it's best to create a new issue as I expect this issue to be closed tomorrow :smiley:
