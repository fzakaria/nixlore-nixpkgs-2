From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: LibreTranslate
Date: Wed, 26 Jul 2023 07:15:26 +0000
Message-ID: <245376.c1651114676@nixpkgs.nixlore.dev>
In-Reply-To: <245376@nixpkgs.nixlore.dev>
References: <245376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245376#issuecomment-1651114676
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @misuzu sorry, but how do I add librentranslate as a service? 🥹

https://github.com/NixOS/nixpkgs/pull/243050

In the meantime something like this should work too:

```nix
{
  systemd.services.libretranslate = {
    description = "LibreTranslate service";
    after = [ "network.target" ];
    wantedBy = [ "multi-user.target" ];
    environment = {
      HOME = "/var/lib/libretranslate";
    };
    serviceConfig = {
      ExecStart = "${pkgs.libretranslate}/bin/libretranslate";
      DynamicUser = true;
      WorkingDirectory = "/var/lib/libretranslate";
      StateDirectory = "libretranslate";
    };
  };
}
```
