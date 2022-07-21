From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Thu, 21 Jul 2022 14:54:08 +0000
Message-ID: <179963.rc926778132@nixpkgs.nixlore.dev>
In-Reply-To: <179963.patch.26fc203d4056@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.patch.26fc203d4056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r926778132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -1,45 +1,45 @@
> [...]
> -  src = if stdenv.isLinux then fetchurl {
> -    url = "https://download-gcdn.ej-technologies.com/jprofiler/jprofiler_linux_${lib.replaceStrings ["."] ["_"]  version}.tar.gz";
> -    sha256 = "sha256-x9I7l2ctquCqUymtlQpFXE6+u0Yg773qE6MvAxvCaEE=";
> -  } else fetchurl {
> -    url = "https://download-gcdn.ej-technologies.com/jprofiler/jprofiler_macos_${lib.replaceStrings ["."] ["_"]  version}.dmg";
> -    sha256 = "sha256-WDMGrDsMdY1//WMHgr+/YKSxHWt6A1dD1Pd/MuDOaz8=";
> -  };
> +  src = fetchurl artefacts.${component}.${stdenv.hostPlatform.system};

Missing ``or throw unsupported system``.
