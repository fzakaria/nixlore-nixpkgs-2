From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 30 May 2021 16:28:58 +0000
Message-ID: <119110.c851026054@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-851026054
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think this prevents you from accidentially overriding settings e.g if you set both `services.peertube.settings.listen.port` and `services.peertube.listenHttp` but set them to different values one of the values is silently lost.
> 
> If the values are different, then the system will generate an error:
> 
> ```
> error: The option `services.peertube.settings.webserver.port' has conflicting definition values:
> - In `.../nixops/deploy/labs/vm11-tech/others/peertube.nix': 443
> - In `.../src-nix/nixpkgs/nixos/modules/services/web-apps/peertube.nix': 80
> (use '--show-trace' to show detailed location information)
> ```
> 
That's good - sorry I didn't just test it.
Still there are two places to set the same option now which I don't like. Especially when you want to look at Peertube's documentation and need to "translate" the option name then.

> In the current variant, it will be easier for the user to find the parameters necessary for work in `nixos-option services.peertube`

There exists `man configuration.nix` (search with "/") which is probably better to discover new options (or the website https://search.nixos.org/options (also exists locally if you search for "NixOS Manual" in the start menu)). `nixos-option` is more for finding the options that are set on the current system and then `nixos-option --recursive services.peertube.settings` would probably help.

Also I would argue that it's easier to just read the official peertube documentation to find the options you need. Now you would need to read the source code of this module to find out which settings are set by which option.


Anybody else has an opinion?
