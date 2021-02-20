From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: only enable media-session if pipewire is enabled
Date: Sat, 20 Feb 2021 12:41:51 +0000
Message-ID: <113772.rc579652109@nixpkgs.nixlore.dev>
In-Reply-To: <113772.patch.f3918b4bc39b@nixpkgs.nixlore.dev>
References: <113772@nixpkgs.nixlore.dev> <113772.patch.f3918b4bc39b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113772#discussion_r579652109
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix b/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix
> @@ -37,7 +37,8 @@ in {
>      services.pipewire.media-session = {
>        enable = mkOption {
>          type = types.bool;
> -        default = true;
> +        default = config.pipewire.enable;

Shouldn't it be `config.services.pipewire.enable`?
