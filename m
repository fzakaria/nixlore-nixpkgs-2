From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sat, 10 Oct 2020 20:46:21 +0000
Message-ID: <100066.rc502830590@nixpkgs.nixlore.dev>
In-Reply-To: <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r502830590
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -46,29 +49,22 @@ assert ngspiceSupport -> libngspice != null;
> [...]
> -  src = fetchFromGitLab (
> -    {
> -      group = "kicad";
> -      owner = "code";
> -      repo = "kicad";
> -    } // versionConfig.kicadVersion.src
> -  );
> +  version = kicadVersion;

Inspecting the diff between `kicad-unstable` from before and after this change, shows justfied change in inputs - the `version` attribute of this dependency for instance, has changed.
