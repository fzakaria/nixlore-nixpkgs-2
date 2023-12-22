From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ALVR
Date: Fri, 22 Dec 2023 00:34:06 +0000
Message-ID: <238102.c1867086866@nixpkgs.nixlore.dev>
In-Reply-To: <238102@nixpkgs.nixlore.dev>
References: <238102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238102#issuecomment-1867086866
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have published a PR. I have tested it and its functional.
Personally, I wasn't actually able to play any games as SteamVR crashes when launching games but this is a fairly common problem on NixOS + SteamVR so I would like others to test it.

Just import the module into your system configuration (not home-manager) and then enable the service like so:
```
programs.alvr = {
  enable = true;
  package = pkgs.callPackage ../../pkgs/alvr { };
  openFirewall = true;
};
```
You will need to manually designate the package until it gets merged into nixpkgs.
