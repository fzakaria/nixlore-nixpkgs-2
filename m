From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vital: init at 1.5.5
Date: Mon, 10 Jul 2023 09:13:31 +0000
Message-ID: <242616.rc1257962133@nixpkgs.nixlore.dev>
In-Reply-To: <242616.patch.886711387b87@nixpkgs.nixlore.dev>
References: <242616@nixpkgs.nixlore.dev> <242616.patch.886711387b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242616#discussion_r1257962133
X-GitHub-Login: drupol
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

There's no reason to have this here, please remove it and use it directly in `fetchurl`.
