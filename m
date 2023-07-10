From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vital: init at 1.5.5
Date: Mon, 10 Jul 2023 09:36:20 +0000
Message-ID: <242616.rc1257987887@nixpkgs.nixlore.dev>
In-Reply-To: <242616.rc1257962133@nixpkgs.nixlore.dev>
References: <242616@nixpkgs.nixlore.dev> <242616.rc1257962133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242616#discussion_r1257987887
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vital/default.nix b/pkgs/applications/audio/vital/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +, curl
> +, xorg
> +, libGL
> +, freetype
> +}:
> +
> +let
> +  pkg_url = version: "https://builds.vital.audio/VitalAudio/vital/${builtins.replaceStrings ["."] ["_"] version}/VitalInstaller.zip";

I got this idea from the reaper package, as it allows them to support darwin more easily. You're right though, it's probably best to remove it here because we don't have darwin yet for this package.
