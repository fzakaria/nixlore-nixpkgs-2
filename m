From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Sat, 20 Apr 2024 19:00:17 +0000
Message-ID: <228586.c2067756677@nixpkgs.nixlore.dev>
In-Reply-To: <228586@nixpkgs.nixlore.dev>
References: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-2067756677
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SimonBrandner looks like you're still passing `wlroots` as an input argument, but it was changed to be `wlroots-hyprland`. My guess is you have to change this (as `wlroots-hyprland` was already introduced in a previous overlay):

```diff
     (final: prev: {
       hyprland = prev.hyprland.override {
         mesa = pkgs.mesa;
-        wlroots = prev.wlroots-hyprland;
       };
     })
```
