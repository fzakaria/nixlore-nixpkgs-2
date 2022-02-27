From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add options to configure daemon
Date: Sun, 27 Feb 2022 00:35:42 +0000
Message-ID: <161492.c1052857172@nixpkgs.nixlore.dev>
In-Reply-To: <161492@nixpkgs.nixlore.dev>
References: <161492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161492#issuecomment-1052857172
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny sorry I whipped that example together a little too quickly. I spent a few more minutes on it and produced a working module. Go ahead and test it out. I used this configuration to test:
```nix
{
  services.opensnitch.enable = true;
  services.opensnitch.settings.LogLevel = 3;
  services.opensnitch.settings.Stats.MaxEvents = 200;
}
```

> how exactly does this work?

Instead of manually copy/pasting default values into the module - which can go out of sync from upstream - we just pull the default values from the file upstream provides and then push the values into `services.opensnitch.settings`. Better than copy/pasting.

> Does it read default values from the packaged config file?

Yes. Exactly.

> How to implement this?

I pushed up changes to [my branch](https://github.com/NixOS/nixpkgs/compare/master...aanderse:nixos/opensnitch) which are working, so you have everything you need.

Let me know if you have any additional questions.
