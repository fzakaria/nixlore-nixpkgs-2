From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .
Date: Sun, 18 Dec 2022 20:22:55 +0000
Message-ID: <206469.c1356868532@nixpkgs.nixlore.dev>
In-Reply-To: <206469@nixpkgs.nixlore.dev>
References: <206469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206469#issuecomment-1356868532
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fc-list output is a bit weird because as I understand it 21.11 should have the variable fonts at the moment (#205641 has not been merged). In particular there should just be two files named `NotoSansCJK-VF.otf.ttc` and `NotoSansMonoCJK-VF.otf.ttc`. I'm on `nixos-unstable` and from checking it's using the variable fonts and they work in LibreOffice just fine.

So my diagnosis is that fontconfig is not finding your newly installed fonts at all, and is finding some stale cached files that probably don't load properly. This is not too surprising as nix-env has many weird "gotcha! it doesn't work" bugs like this. The question is really why it finds any fonts. I guess somehow there is a way to build a profile environment which `nix-env -iA` doesn't trigger. Maybe you have to use the command [nix profile install](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-profile-install.html)? I don't know, never messed around with profiles.

Personally I would recommend avoiding any command line nix install commands, and use declarative configurations. There are two options I know of:

* Just install the fonts system-wide in your NixOS configuration - the NixOS module logic adds installed fonts to the fontconfig search path automatically. This is what I do and it works great (most well-maintained option AFAIK), although of course it does mean you have to `sudo` pretty often.
* If you really want to setup things with a per-user configuration then I would look into [home manager](https://github.com/nix-community/home-manager) which IIRC also has logic to setup and maintain the fontconfig search path.
