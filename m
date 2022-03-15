From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome: be pipewire by default
Date: Tue, 15 Mar 2022 20:25:28 +0000
Message-ID: <163075.rc827381050@nixpkgs.nixlore.dev>
In-Reply-To: <163075.rc823681406@nixpkgs.nixlore.dev>
References: <163075@nixpkgs.nixlore.dev> <163075.rc823681406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075#discussion_r827381050
X-GitHub-Login: Ekleog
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

TBF while debugging this I was wondering whether this assertion should not actually read `cfg.enable -> !config.hardware.pulseaudio.enable`, given how subtle the issue was and how much things looked like they were working properly until I tried using a bluetooth headset.
