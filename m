From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotify-desktop
Date: Fri, 19 Nov 2021 22:53:18 +0000
Message-ID: <141552.c974524467@nixpkgs.nixlore.dev>
In-Reply-To: <141552@nixpkgs.nixlore.dev>
References: <141552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141552#issuecomment-974524467
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nice, thank you - works for me
> 
> with `~/.config/gotify-desktop/config.toml` and my server (which has an open registration):
> 
> ```ini
> [gotify]
> url = "wss://gotify.sum7.eu"
> token = "SECRET"
> 
> [notification]
> min_priority = 1  # optional, ignores messages with priority lower than given value
> ```
> 
> does we like to promote a systemd.unit user file? either? `~/.config/systemd/user/gotify-desktop.service`
> 
> ```ini
> [Unit]
> Description=Desktop notification from gotify
> PartOf=graphical-session.target
> After=graphical-session.target
> 
> [Service]
> ExecStart=/home/genofire/.nix-profile/bin/gotify-desktop
> Restart=on-failure
> 
> [Install]
> WantedBy=graphical-session.target
> ```
> 
> it would be okay for me, that you add me as maitainer, but i am reallly a nix beginner ....

So do I :)

Usually updating existing expressions is easier than creating it, a bump in version and SHAs does the trick.

About the service I was thinking the same but by rule of thumb services that depends on something in $HOME is handled by home manager rather than NixOS modules. So I think a future PR can go there to enable a user service.

EDIT: I asked for review on the PR, if you want to add yourself as maintainer wait once it's merged then add your info to the maintainers list (https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) and in the package.

NOTE: you can check the maintainers-list.nix for an example of this process.
