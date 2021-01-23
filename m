From: "DarthPJB" <DarthPJB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Per-user packages fail to install with altered user.name
Date: Sat, 23 Jan 2021 18:05:33 +0000
Message-ID: <107353.c766153262@nixpkgs.nixlore.dev>
In-Reply-To: <107353@nixpkgs.nixlore.dev>
References: <107353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107353#issuecomment-766153262
X-GitHub-Login: DarthPJB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So: here's where I am at, for anyone who might come across this.

My problem at this time is that `config.environment.etc."/profiles/per-user/<attribute-set-name>/" ` is set incorrectly to the name of the attribute set that creates the user. by the line : `name = "profiles/per-user/${user.name}";`

This leads to the **physical directory structure of /etc/profiles/**

I'm not knowledgeable in Nix as a language enough to correctly understand how to fix this, but am actively researching it.

What i do know is that by modifying the statement that sets the `config.enviroment.profiles` variable from:
``
to:
```
    environment.profiles = [ "$HOME/.nix-profile" ]
      ++ map (user: "/etc/profiles/per-user/${user.name}")
      (builtins.attrValues cfg.users);
```
the user path is added with a value equivalent to the <attribute-set-name>.name value (rather than using the "$USER" environmental variable - plus this was suggested by someone more knowledgeable than me.

~(this seems inherently more secure to me, however there may be unforeseen factors i'm not aware of; so any input here would be valued).~
Doing this is adding every user to the variable; rather than just the user of interest - but i've gained some knowledge about how maps and attributes are handled -_-;

[All my changes so far are on my fork here](https://github.com/NixOS/nixpkgs/compare/master...DarthPJB:user.name-fix)
