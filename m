From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.2.0 -> 0.3.1, callaudiod: 0.0.4 -> 0.1.0
Date: Tue, 02 Mar 2021 19:34:10 +0000
Message-ID: <114879.rc585850337@nixpkgs.nixlore.dev>
In-Reply-To: <114879.patch.d3d57b16d4d1@nixpkgs.nixlore.dev>
References: <114879@nixpkgs.nixlore.dev> <114879.patch.d3d57b16d4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114879#discussion_r585850337
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
> @@ -68,14 +74,15 @@ stdenv.mkDerivation rec {
>      "-Dgtk_doc=false"
>    ];
>  
> -  doCheck = true;
> +  doCheck = false;

There was a new check added in the last update called manager and I get this error, that I don't know how to fix:
```
--- command ---
19:26:54 GSETTINGS_BACKEND='memory' G_TEST_SRCDIR='/build/source/tests' MALLOC_CHECK_='2' G_TEST_BUILDDIR='/build/source/build/tests' G_DEBUG='gc-friendly,fatal-warnings' PYTHONDONTWRITEBYTECODE='yes' /build/source/build/tests/manager
--- stdout ---
# random seed: R02S083552078a96d849a5575aea64448b9d
1..3
# Start of Calls tests
# Start of Manager tests
Bail out! GLib-GIO-FATAL-ERROR: No GSettings schemas are installed on the system
--- stderr ---

(/build/source/build/tests/manager:2496): GLib-GIO-ERROR **: 19:26:54.365: No GSettings schemas are installed on the system
-------
```
