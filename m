From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libliftoff Project version: 0.5.0-dev
Date: Wed, 08 Mar 2023 06:12:54 +0000
Message-ID: <219571.c1459600311@nixpkgs.nixlore.dev>
In-Reply-To: <219571@nixpkgs.nixlore.dev>
References: <219571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219571#issuecomment-1459600311
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Costabo1 i couldnt find a simple way of overrigin derivation from the flake so just forked it

you can see code here, sorry due to auto formatting, the diff is huge

https://github.com/kirillrdy/Hyprland/tree/aarch64

but you should be able to use it in your configuration just by changing url in you flake inputs

```
hyprland = {
        url = "github:hyprwm/Hyprland";

        inputs.nixpkgs.follows = "nixpkgs";
      };
```
to
```
hyprland = {
        url = "github:kirillrdy/Hyprland/aarch64";

        inputs.nixpkgs.follows = "nixpkgs";
      };
```

you can fork that repo so you have your own copy, until you get a better solution from upstream
