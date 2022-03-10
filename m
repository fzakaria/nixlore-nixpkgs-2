From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome: be pipewire by default
Date: Thu, 10 Mar 2022 12:46:51 +0000
Message-ID: <163075.rc823681406@nixpkgs.nixlore.dev>
In-Reply-To: <163075.patch.11dbc23d4985@nixpkgs.nixlore.dev>
References: <163075@nixpkgs.nixlore.dev> <163075.patch.11dbc23d4985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075#discussion_r823681406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -166,7 +166,7 @@ in
>          # Enable CUPS to print documents.
>          # services.printing.enable = true;
>  
> -        # Enable sound.
> +        # Enable sound (may be already enabled by a desktop manager like gnome).

```suggestion
        # Enable sound and puleaudio. Some desktop manager like gnome use pipewire where both should not be enabled.
```
Before it read like whatever, doesn't hurt but both cannot be enabled.

We should probably enforce this with an assert.
