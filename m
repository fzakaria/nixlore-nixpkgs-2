From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: add support for pipewire-jack
Date: Thu, 07 Jul 2022 13:50:47 +0000
Message-ID: <179179.rc915899485@nixpkgs.nixlore.dev>
In-Reply-To: <179179.rc915361460@nixpkgs.nixlore.dev>
References: <179179@nixpkgs.nixlore.dev> <179179.rc915361460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179179#discussion_r915899485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -11,7 +11,12 @@
> [...]
>  , which
>  
> -, jackSupport ? true, libjack2
> +, libjack2
> +, jackSupport ? true
> +
> +# There are multiple options for the jack library. Another choice is "pipewire.jack".
> +, jackLibrary ? libjack2

Please move this to all-packages since the current syntax is prone to errors.
