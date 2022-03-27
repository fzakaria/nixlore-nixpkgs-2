From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome: be pipewire by default
Date: Sun, 27 Mar 2022 15:02:55 +0000
Message-ID: <163075.rc835920493@nixpkgs.nixlore.dev>
In-Reply-To: <163075.patch.11dbc23d4985@nixpkgs.nixlore.dev>
References: <163075@nixpkgs.nixlore.dev> <163075.patch.11dbc23d4985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075#discussion_r835920493
X-GitHub-Login: jtojnar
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

I think it might be sensible to only include this section when GNOME is not used (apparently Plasma does not automatically enable pulseaudio – Pantheon, Cinnamon and Plasma mobile do, but they do not have installer support).
