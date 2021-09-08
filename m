From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Wed, 08 Sep 2021 10:07:07 +0000
Message-ID: <136233.c915102517@nixpkgs.nixlore.dev>
In-Reply-To: <136233@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#issuecomment-915102517
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Thank you for the suggestions!
They made a lot of sense to me & I applied as much as I could by myself.

I noticed, I made a mistake in my PR, it needs to be:
```nix
wantedBy = [ "default.target" ];
```
Otherwise, the cp workaround won't work. I corrected that as well.

You asked, if there is a way around the preStart script.
To my knowledge, it's needed: owncast makes the assumption, we execute it from the source directory. It needs read only access to those two folders. If they  do not exist, it tries to create them by itself. Unfortunately, it won't create all the files necessary for the application to work -> it crashes.

Update:
I was able to make `serviceConfig.StateDirectory` work.
I'm still trying to find a way arround the preStart workarround.

Thank you for your help!!
