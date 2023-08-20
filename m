From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragnarwm: init at 1.3.1
Date: Sun, 20 Aug 2023 10:06:55 +0000
Message-ID: <247909.rc1299349057@nixpkgs.nixlore.dev>
In-Reply-To: <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
References: <247909@nixpkgs.nixlore.dev> <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247909#discussion_r1299349057
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/ragnarwm/default.nix b/pkgs/applications/window-managers/ragnarwm/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://ragnar-website.vercel.app";
> +    description = "Minimal, flexible & user-friendly X tiling window manager";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ sigmanificient ];
> +    changelog = "https://github.com/cococry/Ragnar/releases/tag/${finalAttrs.version}";
> +    platforms = platforms.linux;

1. Order according to https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes . I'm not sure if there's any actual rule to use this order? But most ppl prefer it being roughly that order.
2. Added missing `mainProgram`

```suggestion
    description = "Minimal, flexible & user-friendly X tiling window manager";
    homepage = "https://ragnar-website.vercel.app";
    changelog = "https://github.com/cococry/Ragnar/releases/tag/${finalAttrs.version}";
    license = licenses.gpl3Only;
    maintainers = with maintainers; [ sigmanificient ];
    mainProgram = "ragnar";
    platforms = platforms.linux;
```
