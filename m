From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pantheon-tweaks
Date: Thu, 26 Aug 2021 21:39:50 +0000
Message-ID: <115222.c906761832@nixpkgs.nixlore.dev>
In-Reply-To: <115222@nixpkgs.nixlore.dev>
References: <115222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115222#issuecomment-906761832
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danrabbit thanks for your opinion! the program exists and people want to use it and we at nixos want to empower users to do what they want, even if the choices could be considered bad, like installing proprietary software. that's why it's considered for advanced users. you are responsible for the choices you make and you can end up with a broken system, but it's easy to roll back to a working state. experimenting is encouraged

So i think it's fine for us to offer the package, but we can clarify that "it's not recommended by elementary because it regularly breaks".

>I'm not familiar with NixOS options or what that means so I can't really offer an opinion there

i try to explain quickly: on nixos the whole system is configured by one (or multiple) config. file. as a consequence `/etc` is read-only

if you want to use pantheon, you add this line to the config:

`services.xserver.enable = true;`
`services.xserver.desktopManager.pantheon.enable = true;`

that sets up pantheon with default settings. there are options to change those default, like `environment.pantheon.excludePackages` to remove default apps you don't need...

so the question here is, all current options with `pantheon` in the name relate to official pantheon software, but `services.pantheon.tweaks.enable` would relate to third party software, which is not visible from the name. so it might not be 100% clear all the time

so my suggestion is to clarify it at least in the description of the option that it is third-party and not recommended

the concern is that it could devaluate you branding like the name "pantheon"
