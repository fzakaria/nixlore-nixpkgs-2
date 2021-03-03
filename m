From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Wed, 03 Mar 2021 22:24:40 +0000
Message-ID: <115016.rc586838153@nixpkgs.nixlore.dev>
In-Reply-To: <115016.rc586826352@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev> <115016.rc586826352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#discussion_r586838153
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -860,7 +868,7 @@
>      "tradfri" = ps: with ps; [ ]; # missing inputs: pytradfri[async]
>      "trafikverket_train" = ps: with ps; [ pytrafikverket ];
>      "trafikverket_weatherstation" = ps: with ps; [ pytrafikverket ];
> -    "transmission" = ps: with ps; [ transmissionrpc ];
> +    "transmission" = ps: with ps; [ ]; # missing inputs: transmissionrpc

Worse.

```
{
  "domain": "transmission",
  "name": "Transmission",
  "config_flow": true,
  "documentation": "https://www.home-assistant.io/integrations/transmission",
  "requirements": ["transmissionrpc==0.11"],
  "codeowners": ["@engrbm87", "@JPHutchins"]
}
```

They are two different packages.

https://pypi.org/project/transmissionrpc/
https://pypi.org/project/transmission-rpc/
