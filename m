From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opencascade-occt_7-4 init version freeze at 7.4.0p1
Date: Mon, 05 Sep 2022 09:40:55 +0000
Message-ID: <189762.rc962707590@nixpkgs.nixlore.dev>
In-Reply-To: <189762.rc962375789@nixpkgs.nixlore.dev>
References: <189762@nixpkgs.nixlore.dev> <189762.rc962375789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189762#discussion_r962707590
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencascade-occt_7-4/default.nix b/pkgs/development/libraries/opencascade-occt_7-4/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "opencascade-occt_7.4";
> +  version = "7.4.0p1";
> +  commit = "V${builtins.replaceStrings ["."] ["_"] version}";
> +
> +  src = fetchurl {
> +    name = "occt-${commit}.tar.gz";
> +    url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=${commit};sf=tgz";

My idea was to keep it as close as possible to the current opencascade-occt package. Perhaps it should be changed there first?
