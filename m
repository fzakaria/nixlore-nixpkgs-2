From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] easyeffects: 6.1.3 -> 6.2.3
Date: Tue, 08 Feb 2022 15:53:00 +0000
Message-ID: <158626.rc801786568@nixpkgs.nixlore.dev>
In-Reply-To: <158626.rc801719745@nixpkgs.nixlore.dev>
References: <158626@nixpkgs.nixlore.dev> <158626.rc801719745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158626#discussion_r801786568
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
> @@ -49,15 +52,18 @@ stdenv.mkDerivation rec {
>      ninja
>      pkg-config
>      python3
> +    tbb

That is about right – `nativeBuildInputs` is about dependencies used, or rather, executed at build time. So it is mostly for programs used for locating dependencies, build tools, linkers, documentation generators, etc. `tbb` is a library and while it is possible to build and run an executable linking a library at build time, it is quite rare. So unless you have a reason to suspect a library to be used this way (e.g. `libxslt` contains `xsltproc` program often used for building man pages from DocBook files), it is most likely a runtime dependency belonging to `buildInputs`.

See also https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
