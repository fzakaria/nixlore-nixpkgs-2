From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg: DBG: chan_4 [pinentry to agent_genkey] <- ERR 67108949 No pinentry <GPG Agent>
Date: Thu, 12 Jan 2023 18:27:09 +0000
Message-ID: <210375.c1380829008@nixpkgs.nixlore.dev>
In-Reply-To: <210375@nixpkgs.nixlore.dev>
References: <210375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210375#issuecomment-1380829008
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working this minimal configuration from terminal?:
```
  programs.gnupg.agent = {
    enable = true;
    pinentryFlavor = "tty";
  };

  nixpkgs.overlays = [
     (self: super: {
      pinentry = super.pinentry.override {
        enabledFlavors = [ "curses" "tty" ];
      };
    })
  ];

```
